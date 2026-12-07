Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF68D606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 11:44:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AX8/+LGQ;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=f012CaVd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:Date:From:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=h1GF7NwaH/oLOFXnHdYLJa3a65SpHwVYIOWouyhIKP8=; b=AX8/+LGQ1iTP/Zq2tQeb6QkRR/
	RHF80TtO0y1iqaO4vwhsxVtrgapCLaDChWVy6QIsCP4NvwZqC2OLpf5xJhL9YvJZuUlSyVmpw8er/
	EFU8uj3YsyLujMQI+edBnv+LRCJDJDvjkZnApxKcXdUAl+LQj8/UkfY2Cnl04y+2XV1DPVMU5aIRG
	lWFcW2AL8ofPyXFgCffLGGitMF/usyVVo/v1llLNMFqALX1+8TZiFu54k3F9cToJErZQpJ++GrhWP
	hqUedFxYXMelPhlaSG5eLgPA74UVqfEdAy9x3foG0D/nZ5iUu3+4f1b16OrzT4akEeMUpYQ6WoNSZ
	QMyZtzEw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaX8c-00000005Pt3-2dvr;
	Mon, 07 Dec 2026 11:44:10 +0000
Received: from mail-wm1-x32f.google.com ([2a00:1450:4864:20::32f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaX8Y-00000005Ps3-44kU
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 11:44:09 +0000
Received: by mail-wm1-x32f.google.com with SMTP id 5b1f17b1804b1-4bb666304fdso36836215e9.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 03:44:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796643843; x=1797248643; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=h1GF7NwaH/oLOFXnHdYLJa3a65SpHwVYIOWouyhIKP8=;
        b=f012CaVdxXk/d+K3FchBcT94EGDbf0sCHS2QG53yMNox4MlZEp78OQ8r39NX4v27sZ
         7Z1jP3rHa2o4LnB+wSnSYn7vKzSi3vWrZAhrXP5SCSgAP/kR/rc5SBIcnjKi0WzEDjtc
         6oat3sKZzKDWawBGnaleNFukHGWTgOGrIJvHwAAYW8rnPG3+b1S1FX6B7grImSI796QC
         vtp6GmuglfWQzou0H5+IDN+4yIl0YhCAcfVEPm3C1mqgWXfLbvzfWd/cLf2NYpKe1lfH
         xBu46caP2O1PZWxQpLHTULd33/3V/BILTBurCNLCbbUuY/PMLWKMwxvcLWOp1ooqD4jc
         eeng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796643843; x=1797248643;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=h1GF7NwaH/oLOFXnHdYLJa3a65SpHwVYIOWouyhIKP8=;
        b=Gsa9xUF4AJr3Buk9KCl/MVPbN+PqaWXHaaRA72I+ddTnJxoJliIDDWOYQSFs6SJ9aq
         AqQw6H4rnoboZ9kgpMKG9xg8O4BnMm85wKMo7DabiQMlZhOAm5DsQ9+4tvwleM8XHimp
         cbu0SmgAUq6l6SNfO/Q8HneTag9cyMhEBdxobzyzyD2Ro9q5xspJvfDCO4ssY7xomDVR
         UKZrcCb2K+nkhjTDl7/X9DYV9nhMxjsWeL0qxuijzaokQKwn9w0T3/WVAGtGEa9MIPGI
         qKP82SG7aq+3voB/5ET2RX9/eUGUfU8wIa7BsGYQ2ZbFVraSEVmq62bxkMf9fbP42j8R
         HeOw==
X-Forwarded-Encrypted: i=1; AL+hErFAr2cbAmaIj+XIzX2CCFWIl+esCDkgxrzevY0C7Fsmg6icMClIMmId8u0vBMwIx/C3LJqTT6exu7XJhDanrWo5@lists.infradead.org
X-Gm-Message-State: APuU4Z8wPRD4QAWoBSvKFNvDLV8ufY2uopxcOO92f2E2jkWvP4CTOS9j
	p3qaBiphCdkHvaGSGZbiWb5EEODTiH7NNCBh0uY2JOFV5G0buZ9MkPeiaMZtY4Bt+i4=
X-Gm-Gg: AZFdTZdfxEMF6dTtRXjBYwvULcbETmO6jdd/ggAme0aDQSRovqjVnyqhDCFFWh5EY4K
	efWUUHmcE+evRT/1zkt+C+GkB7479bnV32TpNrdYBN/cS6ck06yfmRjRZQKMTL/Lh2ptLJxV4H+
	PXdwJQHUaLAIY+QTyz4scaYJ6z3aofZNW+iLpzho101IpBlMuelfpWY/JcO//pH+3o/nrgBgnBH
	xQCaKCUR9za/VOG0DzL/8ZYHnpju9kEttizQ5+eFggPVAYlEX1r1GHcAPfYcGc8L9XnhETJf43s
	gNao4SxqkzhWaASsUAgilSlEtTpNpDcVo6j9p6QNbDc72vUUVP6OU4h6eTF+j9+m5Je/sbP/QWz
	yyzKzAE1dqnNG2rbKNYpZoW/5rB5x3S30ZTVKZgMhGfqraIf3Vnc5q3s71PkO3H+BGH2uOiNBNT
	/b7HZ6IwT16ElartT1J00WJk3u7I2EpS0vCPtfMh6fyhYw9RrDHrHaNcpwMKigOFmxKeRQv6RCP
	nBUwb87BNYCMRcmZ3alP4h3VEq9dtVziiAlD2mZi4wjCd3dn4gqckEHLMMyN933fg7sC8cPfORV
	UL+vGWk3Lk+40KaFbOzswdi/188=
X-Received: by 2002:a05:600c:6b6e:b0:4bb:5fd1:92aa with SMTP id 5b1f17b1804b1-4bbeb8bb055mr160970065e9.15.1796643843333;
        Mon, 07 Dec 2026 03:44:03 -0800 (PST)
Received: from localhost ([195.94.148.180])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbf1679cc8sm150858375e9.0.2026.12.07.03.44.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 03:44:02 -0800 (PST)
From: Andrea della Porta <andrea.porta@suse.com>
X-Google-Original-From: Andrea della Porta <aporta@suse.de>
Date: Mon, 7 Dec 2026 12:48:05 +0100
To: Xiaolei Wang <wangxiaolei01@kaihong.com>
Cc: linusw@kernel.org, florian.fainelli@broadcom.com,
	bcm-kernel-feedback-list@broadcom.com, daniel@dragonzap.com,
	iivanov@suse.de, andrea.porta@suse.com, phil@raspberrypi.com,
	linux-gpio@vger.kernel.org, linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2 2/2] pinctrl: rp1: use pinctrl_utils_free_map() for
 map cleanup
Message-ID: <axac9ZBMP38EKTxX@apocalypse>
References: <20261201090717.2470936-1-wangxiaolei01@kaihong.com>
 <20261201090717.2470936-3-wangxiaolei01@kaihong.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201090717.2470936-3-wangxiaolei01@kaihong.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_034407_036251_58F95B47 
X-CRM114-Status: GOOD (  21.47  )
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

On 09:07 Tue 01 Dec     , Xiaolei Wang wrote:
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
> ---
>  drivers/pinctrl/pinctrl-rp1.c | 16 ++--------------
>  1 file changed, 2 insertions(+), 14 deletions(-)
> 
> diff --git a/drivers/pinctrl/pinctrl-rp1.c b/drivers/pinctrl/pinctrl-rp1.c
> index 99566a25ecb4..bf2c300eef29 100644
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


Reviewed-by: Andrea della Porta <andrea.porta@suse.com>

Many thanks,
Andrea

>  
>  static int rp1_pmx_free(struct pinctrl_dev *pctldev, unsigned int offset)
> -- 
> 2.34.1
> 

