# Z Image Turbo - RunPod Serverless Worker
# Fast image generation with Z Image Turbo model

FROM runpod/worker-comfyui:5.7.1-base

# =============================================================================
# LORA
# =============================================================================

# NSFW Master FLUX LoRA for Z-Image Turbo (1.16 GB)
RUN comfy model download \
    --url "https://storage.googleapis.com/parabolio-model-assets/loras/nsfw_master_flux_z_image_turbo.safetensors" \
    --relative-path models/loras \
    --filename nsfw_master_flux_z_image_turbo.safetensors

# =============================================================================
# Z IMAGE TURBO MODELS (~19.5 GB)
# =============================================================================

# Z Image Turbo diffusion model (BF16, ~12GB)
RUN comfy model download \
    --url https://huggingface.co/Comfy-Org/z_image_turbo/resolve/main/split_files/diffusion_models/z_image_turbo_bf16.safetensors \
    --relative-path models/diffusion_models \
    --filename z_image_turbo_bf16.safetensors

# Qwen 3 4B text encoder (~7.6GB)
RUN comfy model download \
    --url https://huggingface.co/Comfy-Org/z_image_turbo/resolve/main/split_files/text_encoders/qwen_3_4b.safetensors \
    --relative-path models/text_encoders \
    --filename qwen_3_4b.safetensors

# VAE (~335MB)
RUN comfy model download \
    --url https://huggingface.co/Comfy-Org/Lumina_Image_2.0_Repackaged/resolve/main/split_files/vae/ae.safetensors \
    --relative-path models/vae \
    --filename ae.safetensors
