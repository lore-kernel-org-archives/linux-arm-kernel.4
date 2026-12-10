Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69C23606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 16:43:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GiZyCiU6;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Eonw7Wkh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=V9LYOzavyd/Zyqk6VpeATBbwwB3HvVPhjVGe/k1nO8g=; b=GiZyCiU635VgQj1hS9t98lY5QE
	BMFYXgNe/R7XX35DITTSpnxNeG3rXYE1Qoi7XxdF8WJ1nZ/d6KcN3B6R4QabEPtXSCzk1ibY2oPKK
	GzkY9DJRb98LY3JMKpJFpJeYjVKqjx8ITnn/NHzTV0Eylj4rG0mrFqmdT8/O6Cb0cyw4BpjwBEB9g
	ol+TGVp12dw5iE0sRg38nf2nSioIBWx3eKa5BNJBmytvXSisohaWCszZw+Zr0Gqhngw04+7Zk+PPs
	p5e+QSAauLASYcYRjnCvXWWfHf3ZSvOMyr4yflcdwRRVRiDfSHITXO/Y2SO00IzoEf59o44Mght/Z
	AxbTtvlQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbhFG-0000000G1H4-1FzX;
	Thu, 10 Dec 2026 16:43:50 +0000
Received: from mail-pl1-x62d.google.com ([2607:f8b0:4864:20::62d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbhFD-0000000G1Ea-1rW1
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 16:43:49 +0000
Received: by mail-pl1-x62d.google.com with SMTP id d9443c01a7336-2f0426a65e0so14542825ad.3
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 08:43:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796921026; x=1797525826; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=V9LYOzavyd/Zyqk6VpeATBbwwB3HvVPhjVGe/k1nO8g=;
        b=Eonw7Wkh002/9oNHiO9CYqo5QxqJax1GNLDahgax3XVlL/SHMMzdYH9rMooLb/IQi7
         Mlz5G0BPA19L878x8eMI/M7oY7qbK2StxTla351vZmdw8Dvd8IQT7EoQPg/3DlQ3WW0A
         H2rANHzrgUKT3RVAPtmg2fDoFjvsUPj7xbpfqCQzvIrLxUdYtssyc3995hkiTxAdntMq
         GScsnC5Nx1lEY3QBjvEdgJCVoEViE0pynhYTJBT3znLOVVR/Ocl71quoBvb6FMKEEq6O
         sU4ZDkfUII1d01TofW4QP66OBbrKyzY3IZ63iq4Kd0ePXk6UwTD9Cwk1TIweHEh7O6i7
         K5Kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796921026; x=1797525826;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V9LYOzavyd/Zyqk6VpeATBbwwB3HvVPhjVGe/k1nO8g=;
        b=fYKGGLKjxB6/lu7CvvGH4hVDuWOqx9ennp6z/egJjATy1NltpIho1eZuA/npeC31gX
         6XlZf6/ihO47Cov4+CbhOWcsY8QDbAsLvbEEuq5M3lrV21dbohomlNcvLRIyfPXrErJl
         1DrHJKE2iSkoxuJfG217LLFZMvZUA68YWmAJmArloLrdibSh4wWePUSeJhD7XKgLQHeK
         GOKUsQcmV37PtyyiDUTbs3VE47All0d88RRTtoWcp6VyqrOGtjTQKhEHQfq3k201uPGD
         rpl6kFGRpJtN+e45Hp4I0ib5VwpE3c3mwlw/a3VZQzBBULx3bVLRt/eh2pM0A9fLpUR9
         JSLg==
X-Forwarded-Encrypted: i=1; AL+hErF8pGLnO7RcQEORQYwBAih35hIFTzfcih8TRr72uCyD4g3JeWQ8YTMscoQqxCpVmAmyKIfuDPtmE/fmqjgVTVYu@lists.infradead.org
X-Gm-Message-State: AB4q+uEhhlGhKeGxV3VS9rpXFZEbdCpl51KtLy4Wmd74SkOZlC1MyW62
	uEm9TwoPw0fvw49cglv4M7DLBtSgBb91BWJZqCCzlidi+d4RBAAHCXk+KvLBzyz3uZg=
X-Gm-Gg: AZFdTZcHc25z4uiOdRmkjd9RWAW0rFj8JvIQb26949+PF/Y8wE+oaLpIBzK6tHiUTB3
	NAmzLKoy+RSQoDX7VYcRZ7vHBy9dmVNQKsM8AQkcdjtGiygaMlSXQzOOa6sIId2e1HUuUXXFZJf
	PU6kgp38A2JlzOTeVrakhn1dnd93pS+8vyNyjpcx0o7qa9+BYiL3EOuVyu73bH93e09jNQT4ALv
	k4vPVmGEjz+8n3jJiiBbxFWmWlt9sF8fMJxjK+3MaxHt1+EZmFwZTaWx3NQiZI940TtrMS+a3lR
	WjvF8MtGDKLlEHXdJietEepdnaUHH4hX8tkXkVZgiRysTdlQcg2ORrCUzYoOlRAb7AuhLjCCIuf
	0wCP2m86zIozukDMs/jZhrPNloOpsyfn3uR1xoDD2vo3h9ETHTuvmx/3G4pVsgUO1b2RHV30/gP
	uzeIiyJ/sHcvlqjV5pS+WL4m2/Fmj1u7RsPTIvkriQ1aJHDEtSKdOAE5zBlIlmUZCRdNbzZpfSN
	olEzF2f1PIdcO+Z22pGShUzq0iRTvHQ3kjl/CPMiDUIVpTXiLl0RpE8RySJSuTOSkzZMjmdnWJQ
	N311zT7sQ6dDEI7fnMWybFsw9174muUo
X-Received: by 2002:a17:902:d48f:b0:2f3:fd5a:8d3 with SMTP id d9443c01a7336-2f42c576c49mr64410805ad.67.1796921026254;
        Thu, 10 Dec 2026 08:43:46 -0800 (PST)
Received: from p14s ([2604:3d09:148c:c800:92bb:9c44:398c:65a1])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3fc1fasm42681245ad.68.2026.12.10.08.43.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:43:45 -0800 (PST)
Date: Thu, 10 Dec 2026 10:43:42 -0600
From: Mathieu Poirier <mathieu.poirier@linaro.org>
To: Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Fabien Dessenne <fabien.dessenne@foss.st.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	linux-remoteproc@vger.kernel.org, devicetree@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	Jens Wiklander <jenswi@kernel.org>,
	op-tee@lists.trustedfirmware.org
Subject: Re: [PATCH v23 0/6] Introduction of a remoteproc tee to load signed
 firmware
Message-ID: <axrWvrAW_Gxg1t1D@p14s>
References: <20261202-rproc_tee_v23-b4-v23-0-bac8e36eb405@foss.st.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202-rproc_tee_v23-b4-v23-0-bac8e36eb405@foss.st.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_084347_526040_3479AA59 
X-CRM114-Status: GOOD (  33.63  )
X-Spam-Score: -2.1 (--)
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This set doesn't apply to rproc-next.


On Wed, Dec 02, 2026 at 03:48:16PM +0100, Arnaud Pouliquen wrote:
> Main updates from version V22[1]:
> --------------------------------
>   
> This version drops the devicetree node describing the OP-TEE remoteproc
> Trusted Application (remoteproc-tee.yaml and its
> "80a4c275-0a47-4905-8285-1486a9771a08" compatible). The Trusted
> Application is a firmware service, discovered on the TEE bus by its
> UUID, so it does not need to be described in the devicetree.
> 
> The st,rproc-tee property now references the OP-TEE firmware node
> itself, followed by the remote processor identifier assigned by the
> secure firmware.
> 
> The mode is selected per remote processor: a remote processor without
> st,rproc-tee is still controlled directly by Linux, so both modes can
> coexist on a platform with several coprocessors (stm32mp2x).
> 
> As a consequence, this version:
> - drops "dt-bindings: firmware: Add TEE remoteproc service binding";
> - updates st,stm32-rproc.yaml: st,rproc-tee references the
>   linaro,optee-tz node, st,syscfg-tz is forbidden in TEE mode, and the
>   example no longer defines a firmware node;
> - updates remoteproc_tee.c: the TEE client device no longer gets a DT
>   node, and rproc_tee_register() checks that the phandle targets a
>   linaro,optee-tz node.
> 
> It also addresses Sashiko review findings on v22:
> - remoteproc_tee: fix a deadlock between rproc_tee_register() and the
>   auto-boot work, make the teardown paths uninterruptible, always call
>   rproc_del() in rproc_tee_unregister(), handle the removal of the TEE
>   backend while remote processors are registered, and validate the
>   resource table address and size returned by the TEE;
> - remoteproc_tee: REMOTEPROC_TEE is now a tristate, to avoid link
>   errors when OPTEE is built as a module;
> - rproc_pa_to_va(): use a phys_addr_t offset to avoid truncation with
>   LPAE;
> - stm32_rproc: parse st,rproc-tee once, fail instead of deferring
>   forever when the OP-TEE node is disabled, and keep the original
>   remove ordering.
> 
> More details are available in each patch commit message.
> 
> Main updates from version V21[2]:
> --------------------------------
> This version removes the st,stm32mp1-m4-tee compatibility string,
> which no longer seems to be accepted by the Devicetree maintainers.
> As a consequence, the stm32-rproc-tee driver, introduced to simplify
> the code, is removed. The STM32 integration reuses the existing
> stm32_rproc driver implemented in V19.
> 
> Main updates from version V20[3]:
> --------------------------------
> To address Rob's concern on v20 concerning resource declaration under
> the tee node, the child-parent hierarchy was replaced by a phandle.
> 
> Main updates from version V19[4]:
> --------------------------------
> Introduction of a dedicated stm32_rproc_tee.c driver and of the
> remoteproc-tee.yaml and st,stm32-rproc-tee.yaml bindings (both dropped
> since).
> 
> [1] https://lore.kernel.org/linux-remoteproc/20260414152904.1679724-1-arnaud.pouliquen@foss.st.com/
> [2] https://lore.kernel.org/linux-remoteproc/20260317180329.1207625-1-arnaud.pouliquen@foss.st.com/
> [3] https://lore.kernel.org/linux-remoteproc/20251217153917.3998544-1-arnaud.pouliquen@foss.st.com/
> [4] https://lore.kernel.org/linux-remoteproc/20250625094028.758016-1-arnaud.pouliquen@foss.st.com/
> 
> Tested-on:
> ---------
> commit b6a9fa34ce41 ("Linux 7.4-rc4"), STM32MP157C-DK2 with an OP-TEE
> build providing the remoteproc Trusted Application.
> 
> Description of the feature:
> --------------------------
> This series proposes the implementation of a remoteproc tee driver to
> communicate with a TEE trusted application responsible for authenticating
> and loading the remoteproc firmware image in an Arm secure context.
> 
> 1) Principle:
> 
> The remoteproc tee driver provides services to communicate with the OP-TEE
> trusted application running on the Trusted Execution Context (TEE).
> The trusted application in TEE manages the remote processor lifecycle:
> 
> - authenticating and loading firmware images,
> - isolating and securing the remote processor memories,
> - supporting multi-firmware (e.g., TF-M + Zephyr on a Cortex-M33),
> - managing the start and stop of the firmware by the TEE.
> 
> 2) Format of the signed image:
> 
> Refer to:
> https://github.com/OP-TEE/optee_os/blob/master/ta/remoteproc/src/remoteproc_core.c#L18-L57
> 
> 3) OP-TEE trusted application API:
> 
> Refer to:
> https://github.com/OP-TEE/optee_os/blob/master/ta/remoteproc/include/ta_remoteproc.h
> 
> 4) OP-TEE signature script
> 
> Refer to:
> https://github.com/OP-TEE/optee_os/blob/master/scripts/sign_rproc_fw.py
> 
> Example of usage:
> sign_rproc_fw.py --in <fw1.elf> --in <fw2.elf> --out <signed_fw.sign> --key ${OP-TEE_PATH}/keys/default.pem
> 
> 5) Impact on User space Application
> 
> No sysfs impact. The user only needs to provide the signed firmware image
> instead of the ELF image.
> 
> For more information about the implementation, a presentation is available here
> (note that the format of the signed image has evolved between the presentation
> and the integration in OP-TEE).
> 
> https://resources.linaro.org/en/resource/6c5bGvZwUAjX56fvxthxds
> 
> ---
> Arnaud Pouliquen (6):
>       dt-bindings: remoteproc: st,stm32-rproc: Add st,rproc-tee
>       remoteproc: core: Introduce rproc_pa_to_va helper
>       remoteproc: Introduce optional release_fw operation
>       remoteproc: Add TEE support
>       remoteproc: stm32: Create sub-functions to request shutdown and release
>       remoteproc: stm32: add OP-TEE backend support
> 
>  .../bindings/remoteproc/st,stm32-rproc.yaml        |  50 +-
>  drivers/remoteproc/Kconfig                         |  11 +
>  drivers/remoteproc/Makefile                        |   1 +
>  drivers/remoteproc/remoteproc_core.c               |  56 ++
>  drivers/remoteproc/remoteproc_internal.h           |   6 +
>  drivers/remoteproc/remoteproc_tee.c                | 773 +++++++++++++++++++++
>  drivers/remoteproc/stm32_rproc.c                   | 252 ++++---
>  include/linux/remoteproc.h                         |   6 +
>  include/linux/remoteproc_tee.h                     |  88 +++
>  9 files changed, 1153 insertions(+), 90 deletions(-)
> ---
> base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
> change-id: 20261202-rproc_tee_v23-b4-8e4faa0aa281
> 
> Best regards,
> -- 
> Arnaud Pouliquen <arnaud.pouliquen@foss.st.com>
> 

