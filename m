Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A323606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 17:26:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LkIrxwpH;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=SWsGKrkO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:Date:From:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=qgsZ+9L2JGwv7Ye/H6EP6SPUONbTZ5GJ2V75O8xfInA=; b=LkIrxwpHIEFXGS1EDLGBGcAVVt
	kPjc+llu03gfYDS4FSGLYYbUQ8/Rwh77SA2r4w8obtgMlikFVuQX2wQ8C38BLHEadrJXQABeVlitO
	jsIT7TFa5pFLWCr+jVxd6Gy0e5nRGJVUOrxn1374q9YLMBdqB4nwd572wdjO9A+ZqTqo531MrH6o3
	qaFvi9fMLBddz8xo+5DSyu3TXN0tVzhWZ9iHterI654iUtHFKAF+b2yq5VAmH72j/cJSqoObs0SSx
	3je81xqJR+XvMxJ+lRpCzIjFaqn3iyhl28IKhOrKIJYyapIosQpRg65C8EKvyU6NXM9Mw2UdnntfR
	7gB+Irqw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbhuU-0000000G8N1-20km;
	Thu, 10 Dec 2026 17:26:26 +0000
Received: from mail-wm1-x332.google.com ([2a00:1450:4864:20::332])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbhuP-0000000G8KY-2r2X
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 17:26:25 +0000
Received: by mail-wm1-x332.google.com with SMTP id 5b1f17b1804b1-4bc1c346855so672895e9.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 09:26:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796923580; x=1797528380; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qgsZ+9L2JGwv7Ye/H6EP6SPUONbTZ5GJ2V75O8xfInA=;
        b=SWsGKrkO3pypLTCWhMDVQAAF94uKFWeEY+x1brj49OwqKkZd4us5FYISyF1d4R137u
         KrjBlfwd6zkp42Y2ah61FnLnZj+DAHZC7o5DZHGuIE+NQImz+iPYb2RMg5LdJFHu7VoB
         kbK0k3D88dvgTMpT3UkASpOmlxi/3mI6CvIIdJn63IPvPiHa94WiKVYHwAl6/UHz0//P
         do9O3EyQEKvequ3JR5xABfvvHQjp7GORM8SmpMe+0b84twdnODQpcUSERJ8B8Qi2/1jR
         5t2yFf7se+XULMjm8w27qckwu4n4yFAJKUMuoHlAW2DLbg4sDMBZ0/t9VbTF8oX4C6sP
         KFdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796923580; x=1797528380;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qgsZ+9L2JGwv7Ye/H6EP6SPUONbTZ5GJ2V75O8xfInA=;
        b=CFM7Y/316sKPm5pERS6mCylIVQEKP5Cj+xmDLZZBg0WWpDB3kA4oPtDuzDBqiVw3Zt
         MrYl8V0h6BP3PEJEKUOpL3pfywyzLJfCidr+wC1tpxG3o5iWpXrhjJtuKjbEXs3C8wdL
         nJ/EwfPmklUmMJ2puBpA3HsdCR2gqHutujpeq9riC/34pVPJIPpo+MWBjzUR7GVPF2fR
         ETweSeiSw212yokBx27tt+S+yJ9SqhRF8fBEupQ+D8Igzs9rIZiOxNZluz057Rxgg8vB
         0lp7sCuHHzAxxwVVwFBl7ui6d59eHldED0eKaw0MWPk2bgkDMzSp+NtalkNgAj/SNsXA
         Q79w==
X-Forwarded-Encrypted: i=1; AL+hErE6NiqG3VLnYktur48NtHwdylj7l6M8oPVxGg74b9Sop2Orb7d8a9tDd38eVLl2lBjzogWMWUibxS5NAQtzxjho@lists.infradead.org
X-Gm-Message-State: APuU4Z+ZqyEW5BBOuxTgsERTCUmuQwpIhgEkHMzPhoLHcoqci4N99m5T
	O6worJNQx6jFntluRV2hDszAX12/EwDVAGGpOJbXqG1lqLoPccCp/nlZqEjQhbLHAVM=
X-Gm-Gg: AZFdTZcNrrK1MGk/hdNZsWObbbcSRMrZxV8Ji3Sg07zSLMUqRTQF135hgQakuiMmVkB
	bLdtpSLVyK6+mzTrLaXncCu+8UE1OswSKZlCL0/oK2eH4YzK3fcn7R89SxvLUyFMiyf8hn6/m43
	zE1AcHvMMFDwuiAexfJj/JEISK5XfMH1TK5jwZvDeSM4Z1B2Pcj/9v3r67vDwQGLdw1b5YefHkO
	9hZ8o9O3b2txjWuFpxQ92mJYR9uET4PoyEtQZmh3IgOQA1BB+oFSrIH4qqnwQ2562g5SLtY2hAR
	ZQdUYvwi2pik+74U1huJUxf79kqO5JzeF+T5cwaUaLdRAIj0acStBsLuaSW8975p+ztDMPc/q+1
	vWCusu8uGFgNXmkjEQh/QoKcUwzAjnfXtu+1Obl9dKvyh/kIDPcCWiEJJJQI6p8zpbYSMBkrSYc
	p6gOAPrWbDrQn1xUtoySqTsKxETh260USBd5fwznPcMz4PBtvXxyW9ZXTF+MfXNMCAH+7VOf30A
	hqKCAMoBE9H43bC9fAH+cFnfIGnmp5lP2sEad4XZSR/bFcNvY3dqRT+e21qHhn/CNE8uHhziznV
	4f7CTvrV6FB7guBuow4iTkFzCTvl
X-Received: by 2002:a05:600c:19cc:b0:4bb:5f43:23bb with SMTP id 5b1f17b1804b1-4bc27a40ea1mr321765e9.33.1796923579804;
        Thu, 10 Dec 2026 09:26:19 -0800 (PST)
Received: from localhost ([195.94.148.180])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e192e12b29sm7988776f8f.8.2026.12.10.09.26.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 09:26:19 -0800 (PST)
From: Andrea della Porta <andrea.porta@suse.com>
X-Google-Original-From: Andrea della Porta <aporta@suse.de>
Date: Thu, 10 Dec 2026 18:30:23 +0100
To: Xiaolei Wang <wangxiaolei01@kaihong.com>
Cc: linusw@kernel.org, florian.fainelli@broadcom.com,
	bcm-kernel-feedback-list@broadcom.com, daniel@dragonzap.com,
	andrea.porta@suse.com, iivanov@suse.de, phil@raspberrypi.com,
	linux-gpio@vger.kernel.org, linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v3 2/2] pinctrl: rp1: use pinctrl_utils_free_map() for
 map cleanup
Message-ID: <axrhr41Qo7FNunww@apocalypse>
References: <20261210085905.3478639-1-wangxiaolei01@kaihong.com>
 <20261210085905.3478639-3-wangxiaolei01@kaihong.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261210085905.3478639-3-wangxiaolei01@kaihong.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_092621_730626_2BDEDDC1 
X-CRM114-Status: GOOD (  21.07  )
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
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On 08:59 Thu 10 Dec     , Xiaolei Wang wrote:
> The rp1 driver open-codes a dt_free_map callback that frees the config
> arrays of pinctrl maps and the map array itself.  This duplicates
> pinctrl_utils_free_map(), which the pinctrl core already provides for
> exactly this purpose.
> 
> The local copy only handles CONFIGS_PIN maps.  Because the driver can
> delegate map creation to the generic pinconf DT parser, CONFIGS_GROUP
> maps may also be produced, and their config arrays would be leaked by
> the open-coded version.  The core helper handles both types, so using
> it removes the duplicate code and closes that leak at the same time.
> 
> Fixes: e3ce7b897388 ("pinctrl: rp1: Implement RaspberryPi RP1 pinmux/pinconf support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Xiaolei Wang <wangxiaolei01@kaihong.com>

Reviewed-by: Andrea della Porta <andrea.porta@suse.com>

Many thanks,
Andrea

> ---
>  drivers/pinctrl/pinctrl-rp1.c | 16 ++--------------
>  1 file changed, 2 insertions(+), 14 deletions(-)
> 
> diff --git a/drivers/pinctrl/pinctrl-rp1.c b/drivers/pinctrl/pinctrl-rp1.c
> index 1cc037e38eb4..c37a8eed2c4a 100644
> --- a/drivers/pinctrl/pinctrl-rp1.c
> +++ b/drivers/pinctrl/pinctrl-rp1.c
> @@ -1089,18 +1089,6 @@ static void rp1_pctl_pin_dbg_show(struct pinctrl_dev *pctldev,
>  		   irq, irq_type_names[pin->irq_type]);
>  }
>  
> -static void rp1_pctl_dt_free_map(struct pinctrl_dev *pctldev,
> -				 struct pinctrl_map *maps, unsigned int num_maps)
> -{
> -	int i;
> -
> -	for (i = 0; i < num_maps; i++)
> -		if (maps[i].type == PIN_MAP_TYPE_CONFIGS_PIN)
> -			kfree(maps[i].data.configs.configs);
> -
> -	kfree(maps);
> -}
> -
>  static int rp1_pctl_legacy_map_func(struct rp1_pinctrl *pc,
>  				    struct device_node *np, u32 pin, u32 fnum,
>  				    struct pinctrl_map *maps,
> @@ -1286,7 +1274,7 @@ static int rp1_pctl_dt_node_to_map(struct pinctrl_dev *pctldev,
>  	return 0;
>  
>  out:
> -	rp1_pctl_dt_free_map(pctldev, maps, reserved_maps);
> +	pinctrl_utils_free_map(pctldev, maps, reserved_maps);
>  	return err;
>  }
>  
> @@ -1296,7 +1284,7 @@ static const struct pinctrl_ops rp1_pctl_ops = {
>  	.get_group_pins = rp1_pctl_get_group_pins,
>  	.pin_dbg_show = rp1_pctl_pin_dbg_show,
>  	.dt_node_to_map = rp1_pctl_dt_node_to_map,
> -	.dt_free_map = rp1_pctl_dt_free_map,
> +	.dt_free_map = pinctrl_utils_free_map,
>  };
>  
>  static int rp1_pmx_free(struct pinctrl_dev *pctldev, unsigned int offset)
> -- 
> 2.34.1
> 

