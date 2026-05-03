.PHONY: build deploy clean help info

# Environment variables with defaults
# Users can override these by: make target ROKU_IP=192.168.1.100
# Or by setting them in their shell: export ROKU_IP=192.168.1.100; make target
# ROKU_IP ?= 192.168.1.100
# ROKU_USER ?= rokudev
# ROKU_PASSWORD ?= your_password_here
PACKAGE_NAME ?= bokeh-roku

# Build the zip file
build:
	@echo "Building $(PACKAGE_NAME).zip..."
	zip -r $(PACKAGE_NAME).zip manifest source/ components/ images/ -x "*.DS_Store" "*.git*"
	@echo "✓ Package created: $(PACKAGE_NAME).zip"

# Deploy to Roku device
deploy: build
	@echo "Deploying to Roku at $(ROKU_IP)..."
	@if [ "$(ROKU_IP)" = "192.168.1.100" ] && [ -f .env ] && grep -q "ROKU_IP=192.168.1.100" .env; then \
		echo "⚠ WARNING: ROKU_IP is still set to placeholder 192.168.1.100"; \
		echo "Update the ROKU_IP in your .env file or pass it on command line:"; \
		echo "  make deploy ROKU_IP=YOUR_ACTUAL_IP ROKU_PASSWORD=YOUR_PASSWORD"; \
		exit 1; \
	fi
	@if [ -z "$(ROKU_PASSWORD)" ] || [ "$(ROKU_PASSWORD)" = "your_password_here" ]; then \
		echo "⚠ WARNING: ROKU_PASSWORD is empty or using placeholder"; \
		echo "Set it in .env file or on the command line:"; \
		echo "  make deploy ROKU_PASSWORD=YOUR_ACTUAL_PASSWORD"; \
		exit 1; \
	fi
	@echo "Uploading $(PACKAGE_NAME).zip to http://$(ROKU_IP)..."
	@RESPONSE=$$(curl -s --digest \
		-u "$(ROKU_USER):$(ROKU_PASSWORD)" \
		-F "mysubmit=Install" \
		-F "archive=@$(PACKAGE_NAME).zip" \
		"http://$(ROKU_IP)/plugin_install"); \
	printf '%s\n' "$$RESPONSE" | perl -0777 -ne 'while (/<font color="red">(.*?)<\/font>/gs) { my $$msg = $$1; $$msg =~ s/^\s+|\s+$$//g; $$msg =~ s/\n[ \t]*/\n/g; print "$$msg\n"; }'; \
	printf '%s\n' "$$RESPONSE" | grep -qE "Compilation Failed|Install Failure" && exit 1 || true
	@echo "✓ Deployment complete!"

# Clean up build artifacts
clean:
	@echo "Cleaning build artifacts..."
	rm -f $(PACKAGE_NAME).zip
	@echo "✓ Cleaned"

# Show current configuration
info:
	@echo "Roku Deployment Configuration:"
	@echo "  ROKU_IP: $(ROKU_IP)"
	@echo "  ROKU_USER: $(ROKU_USER)"
	@echo "  ROKU_PASSWORD: $(ROKU_PASSWORD)"
	@echo "  PACKAGE_NAME: $(PACKAGE_NAME)"
	@echo ""
	@echo "To deploy: make deploy"
	@echo "To build only: make build"
	@echo "To clean: make clean"
	@echo ""
	@if [ -f .env ]; then \
		echo "Current .env values:"; \
		grep -v '^\#' .env | grep -v '^\s*$$'; \
	fi

# Help
help:
	@echo "Bokeh Roku Client Build and Deploy"
	@echo ""
	@echo "Targets:"
	@echo "  make build          - Build the zip package"
	@echo "  make deploy         - Build and deploy to Roku device"
	@echo "  make clean          - Remove build artifacts"
	@echo "  make info           - Show current configuration"
	@echo "  make help           - Show this help message"
	@echo ""
	@echo "Configuration:"
	@echo "  Update .env file with your Roku device details, or pass on command line:"
	@echo "  make deploy ROKU_IP=192.168.1.100 ROKU_PASSWORD=your_password"
	@echo ""
	@echo "Example .env file:"
	@echo "  ROKU_IP=192.168.1.100"
	@echo "  ROKU_USER=rokudev"
	@echo "  ROKU_PASSWORD=your_password_here"
