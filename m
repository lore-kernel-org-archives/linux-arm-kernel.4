Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96B76606A329
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 11:09:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ntamTuCX;
	dkim=pass (2048-bit key) header.d=raspberrypi.com header.i=@raspberrypi.com header.a=rsa-sha256 header.s=google header.b=t4yfV7j9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ptKrwYM10p71ee8E0aLkeru1p1RP8M53yg3gL21oS0U=; b=ntamTuCXZTWq91RLFQhrVOMhYQ
	OMNS6SB8AfbV3mvoBEmxIA9gVLQat/dqK0T8TREAZRyVah6TvTvZlAzgtvuRuK/V4QVgec6baGRjr
	ilqgv2HOV9V26ACOslg/QYY5vgeJFIpnGKJ3oHt5GuXxjxsXc5GDL1KozA9EFTJccBvOBaaaZ/A9c
	WY04TPE5HctLWmx9ecDLmoehQU40KDKfe9m6qMyVCfARTJSgu8qQhq1Iff2QNU8AwIeB6uH7hm/ya
	rJvz6amotCdqZhsSul+kqQIcUanMwoZ3fj8kIe3fCvFPdlJwgs0a08BXipuO5CX1oxAFw2XFhsiIj
	s6R15TBw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe9M9-0000000GVkT-29XV;
	Thu, 17 Dec 2026 11:09:05 +0000
Received: from mail-ot1-x331.google.com ([2607:f8b0:4864:20::331])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe9M6-0000000GViu-0IG7
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 11:09:03 +0000
Received: by mail-ot1-x331.google.com with SMTP id 46e09a7af769-8651abf0325so359041a34.3
        for <linux-arm-kernel@lists.infradead.org>; Thu, 17 Dec 2026 03:09:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797505741; cv=none;
        d=google.com; s=arc-20260327;
        b=I3FfFNmw+IYalnu9NnC2kqxbpfTtw1922inslz56A38OB+8l283vf1ttspgeTQdTOx
         Cf24PXOuguSSl1BDo0YHlvTh4vjH3KSPNZwjL1pyHhz90OI/a7gDyLEMJ7QL1xC95cSp
         ILpY1YTacnBAFP6+xl18vI9i+7s1k3zvIEaht21gdtReySBBmAmu5P7DRG/Mdb72cUrJ
         +EzPPuz1+p90vAJMMMFcg317VFPooBA4CYXWav9Ppj/Gw5jJyOlA9EIvUu33HJ84CFBL
         fKaeKFRf7Ooh/xRIBIlr+N1JPdQGc8KKqXjAfLII4mrJhL5fskMikURs4Vrx39y2CRw/
         Yj/A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=ptKrwYM10p71ee8E0aLkeru1p1RP8M53yg3gL21oS0U=;
        fh=vUDGoa6p8qoJP69RsvN2/804AI/fh2sV98UN+vua/44=;
        b=gEJ6h6q5fAR6N2ykbIsusKR5PrG1HxL+4EZ+hNgUiuHRxTXGFLT12aLoXPJ8c6aGHb
         eEek+YeM36S1hlSjH9wr80UPT8DH9NIvPn2jfBlBDUU37y/Pk5H+d+S1IY/63oFMjnvG
         KUoptlSIWfX1ivmtsofAgW2WtjbpZHbejZgdfx+QCPqioKPL3k30G/zrYuy3Eg3uowwt
         N7le6DSVvFjnPU0/eyDiRNXiL4yD+1NdF4DQ/VcK+8x3E+KZZAGOomUCIM6bt8iu9rLN
         EOXK3pyxQVTgwpbSjFx8HltrdToFIwpGAhb0AQlr6W/quNBflY5gh108yH9N7XZ9s1lL
         5Eqg==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=raspberrypi.com; s=google; t=1797505741; x=1798110541; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ptKrwYM10p71ee8E0aLkeru1p1RP8M53yg3gL21oS0U=;
        b=t4yfV7j9GGz47zq9pMhN/DtON2+CzwUoQYDc6SOnCP5QWGSTEMdVPKPbWcI0C77fzw
         d0KxLEMGMCLlWdeYBHf41BozCS6bkLACKEzL+9Eym/GGjD222iEeSN9KIsgt9XBa1EGt
         jf5M0nxiBT78HHUhMt41hAr+iNWMHgJkazJEmz+zySz9sRpLheJc7NTJq4x4sHJFBGZ7
         KF/RskE4Zip8Ey4pe+27U4tNhhhydSEc6OIYYWPZLsbStcPIvzdw9IMk7yObHz296s4p
         PQMM1x6HW0qpxOcLiUK9Rp31yMcWXhCIGn5Dpd89kf4LO5I/LU+FD6Kh899lqVF4lnVk
         Cwyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797505741; x=1798110541;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ptKrwYM10p71ee8E0aLkeru1p1RP8M53yg3gL21oS0U=;
        b=tRy59jbuS4/lWxgqgfj+gNRaLLaEoaiT5XgRMssX+N7K3xKc3N2ckcpm4Hp+SdRVUg
         i3dHYcAZMitxqndfba1b+AEhQNJNgrsszquwF03aMEncbrqoNn2+OjZtt6hoZEKY7jTz
         HGaaR1uMmsvjpl1QdO3Ultdp7x16WXeHO6V86CeheLhxHYKFF66QhSFi9MMNpSbw/TLU
         0PPHY6hg8ZS9MSnOGgghGI+jb/1gSMVKezLaPARArTXhKu6Pt7L+KgdL7CODxbUOWVRE
         o0cU5qHRzeo6XuaccCBVMRoo1NxaWmxPWstOC+YLthWyrz3h4FzFIzWcXynysjKFA9go
         wPhg==
X-Forwarded-Encrypted: i=1; AL+hErFOLLHFRP/S31pEBC1vypSQ0CcWUMpHtb2BbTwfuvOpbvXAbIbP8DMMu683FKO3ZK/wGBgFa6CMveUxVOVwo6UZ@lists.infradead.org
X-Gm-Message-State: AB4q+uGOrjNyne0UpOdgstWkG+mODn6r7+eQJblh1UrOVw4eAracvD9o
	XzCVV4un/n+EOF4pfJfOtWhaL+Eq3M7oGPsPimQWK4drwzl6kcS/TeZBfxHUjyr2q7IG1y6jNYY
	c99b+7M3esoy7keB77gcvIRtZ5Nko5f8BIZ+JELzLyA==
X-Gm-Gg: AZFdTZe0I7H8tU3BMU5DwIfao1lUlB2kzP8qjBsLOhhoM4/wMkRG8TsKeuREN0k6jT7
	DFPY7HkaYh58MAf1ZSH+V6vSYMb6HG4Q44FDxpSQYY2beQpxHJMnB+VC6yYfFvVKJIkmIWtW7Cm
	LTnp8A7CC7H8yQx28J6fj41MglLlv/zxKn71Qf85lcVPpgfis63OmGFsnXfvvDJP0CTPsxS60Nl
	6M8vDYMXg4Ka2KV1rUKk5vTPG33XwzAmvwGe3cVHQMeXSEmlxfJKsMAqKA1mOIzP99P4NCQOIsg
	EECeyhRqnidZhN8ky663vKogqdZofLOBQ9YgwbJSVlUJBtkCQKS046ejfhekClIHJvC/ciuL3ER
	eXS1R29HmzIblb2H4b5anEmEe5ER9xZScMCXQE3E9bXw2Jebxb0O7v3I+mjtT1z6ik43iLuNvZE
	xnZFC41AYuWlM3OrtJOnvV5AzbCB3PHJlevM0h+FT7fsN7gKevDPdYD+ZnCieCxKpH9Z0NwdBtA
	Q==
X-Received: by 2002:a05:6820:c5d4:20b0:71d:fd5d:2a6b with SMTP id
 006d021491bc7-725e1d8ff95mr601990eaf.72.1797505740610; Thu, 17 Dec 2026
 03:09:00 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261210-rpi-cfe-fix-comp-v1-1-38f499d0ab68@ideasonboard.com>
In-Reply-To: <20261210-rpi-cfe-fix-comp-v1-1-38f499d0ab68@ideasonboard.com>
From: Dave Stevenson <dave.stevenson@raspberrypi.com>
Date: Thu, 17 Dec 2026 11:08:44 +0000
X-Gm-Features: Aa3M54okxQZQm6wSdkO9Rwo_9dCWA1ms0UNu4w0TvUdCcTgQ9pZZYiSRFOM3rnU
Message-ID: <CAPY8ntBRbxbGEZiyF53tF2dQ329yw6P=Bp_ri_Pbq5Z+M7ET_g@mail.gmail.com>
Subject: Re: [PATCH] media: raspberrypi: cfe: Fix the compression control
 register value
To: Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>
Cc: Raspberry Pi Kernel Maintenance <kernel-list@raspberrypi.com>, Mauro Carvalho Chehab <mchehab@kernel.org>, 
	Florian Fainelli <florian.fainelli@broadcom.com>, 
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
	Naushir Patuck <naush@raspberrypi.com>, Sakari Ailus <sakari.ailus@linux.intel.com>, 
	Mauro Carvalho Chehab <mchehab+huawei@kernel.org>, Alen Karnil <alen.karnil@ideasonboard.com>, 
	linux-media@vger.kernel.org, linux-rpi-kernel@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_030902_280089_7BD222E6 
X-CRM114-Status: GOOD (  19.41  )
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, 10 Dec 2026 at 10:06, Tomi Valkeinen
<tomi.valkeinen@ideasonboard.com> wrote:
>
> Capturing compressed frames from the CSI nodes (i.e. not via FE) does
> not work, and the frames are received uncompressed.
>
> The issue is in csi2_set_compression(), where the driver writes to the
> register with the aid of set_field(), but has the value and mask
> parameters swapped.
>
> Pass the arguments in the right order.
>
> Fixes: 6edb685abb2a ("media: raspberrypi: Add support for RP1-CFE")
> Cc: stable@vger.kernel.org
> Signed-off-by: Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>

Reviewed-by: Dave Stevenson <dave.stevenson@raspberrypi.com>

> ---
>  drivers/media/platform/raspberrypi/rp1-cfe/csi2.c | 6 +++---
>  1 file changed, 3 insertions(+), 3 deletions(-)
>
> diff --git a/drivers/media/platform/raspberrypi/rp1-cfe/csi2.c b/drivers/media/platform/raspberrypi/rp1-cfe/csi2.c
> index 66d0dde6d840..9138a5769fb9 100644
> --- a/drivers/media/platform/raspberrypi/rp1-cfe/csi2.c
> +++ b/drivers/media/platform/raspberrypi/rp1-cfe/csi2.c
> @@ -304,9 +304,9 @@ void csi2_set_compression(struct csi2_device *csi2, unsigned int channel,
>  {
>         u32 compression = 0;
>
> -       set_field(&compression, CSI2_CH_COMP_CTRL_OFFSET_MASK, offset);
> -       set_field(&compression, CSI2_CH_COMP_CTRL_SHIFT_MASK, shift);
> -       set_field(&compression, CSI2_CH_COMP_CTRL_MODE_MASK, mode);
> +       set_field(&compression, offset, CSI2_CH_COMP_CTRL_OFFSET_MASK);
> +       set_field(&compression, shift, CSI2_CH_COMP_CTRL_SHIFT_MASK);
> +       set_field(&compression, mode, CSI2_CH_COMP_CTRL_MODE_MASK);
>         csi2_reg_write(csi2, CSI2_CH_COMP_CTRL(channel), compression);
>  }
>
>
> ---
> base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
> change-id: 20261210-rpi-cfe-fix-comp-5ea40ad362c3
>
> Best regards,
> --
> Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>
>

