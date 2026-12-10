Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69981606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 17:26:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DEOvyEUN;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=RLLE0ZrH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:Date:From:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=jrOghI25VUCYWH5z+9+wRV6Luto2hvkr7qnlM9tDwNM=; b=DEOvyEUNibD33frUTBlUADxonT
	/lGbmQQ4dan5UiyDexUaWUqyHW/JDSHteOGZMfcJodwwDXaDGlZsUfANzRYQAbpElpAOP8fpon7Q0
	4vpl2p07cF/yIb8+vMB3rqHEhKlKoV1D9bKD+Dmbg0WPA/UwsS5jbTu1MgBdmDetFHopoTPnz7Gwk
	HlOce+I/CGIdbkbIqii5Vl0j1vnWEoL1DM8XpCzQ2g7Njr/8tgma0y8lQBWuZVjwyct8KA6xN0qZ1
	jwZ4tZaKHvMipY4rXkdE0iKPT+lsvyV+bhpIaiXrm8WAiYAqxmnMkBLDJM9eGCij5BvJGzemns9uV
	ue0xkbQQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbhu1-0000000G8BS-3oU1;
	Thu, 10 Dec 2026 17:25:57 +0000
Received: from mail-wr1-x42e.google.com ([2a00:1450:4864:20::42e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbhtz-0000000G89M-2eS0
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 17:25:57 +0000
Received: by mail-wr1-x42e.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso10065f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 09:25:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796923554; x=1797528354; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jrOghI25VUCYWH5z+9+wRV6Luto2hvkr7qnlM9tDwNM=;
        b=RLLE0ZrH8fWL+EtoG55vJnLufIzRDgWpY830BaQNyU9fuphV91EkRs1reIWC9Tz5U6
         8tVzmhrq0kz3vLUq8yuAja7f+y3gDbQNjLvNLytMFNaRVkRxCt7AEx0ASQpCr9RbpBp+
         kuFAPi0zgx7nQn/5wfIIknNSMIalo1z0JOThndFZXyz0X3R5edQf2ydCkpPOjHYP3C/k
         i9cNvp8NV57LZNTUqGD/YiGbX+GEVRTNko/eTwON5AwGmLOktrngoekJywVT738Znuqv
         N5C1ENvVsjIn8hPQjbgmhj3Gdju7yxexARJFUT2GccsuG4vI5Wi1Vfb0sYyvhKPpr67q
         Wrtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796923554; x=1797528354;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jrOghI25VUCYWH5z+9+wRV6Luto2hvkr7qnlM9tDwNM=;
        b=qn3OkUvvqiXppb1q+JKtc62GJcO+IW3AoGNE1/vmMIcEn6donZkuV3Q+UoLDpr+IJP
         ckgsr5IAgK3kYTjn84qZ9/AWc/2Mx+Luy2oa9RSqq8YoX+Nhx4vN1RmUUgfP9GwBd6e7
         e+/FsQPpEObb0uB1FucZPRQmz33bffVSKRfeLwD0dG/U1EsiZBaiGCwcMHrVzM5LhFZE
         EH6bicftNnR7QHkJuGVvM6fzqt3WB3J4VmLonRuqFuv2IymKhn9RGsyrRw26gVJB8UbO
         JW0dRJdVv6VzcuN9kWmMue1WfVpRRe7F9rR1rioynPA29PFA2zupevDtT0Fd137+vMBo
         Kh+Q==
X-Forwarded-Encrypted: i=1; AL+hErEBCpLIW5UjJe0sVkTRpdMxIoqaF9QwexlZ9zSHQsPY1JC2b09PoMgo+Zo6sGoRtcChgKAKnoZPqVAW2gDI16TY@lists.infradead.org
X-Gm-Message-State: AB4q+uFzalxeuxGFFxbEIMk3u+LguvCErC5NtHI8mMa56jZOpceLRRQ5
	lJ9/ZH9KhTMIBnlYMWvRMqCbVLG8YnstrEFEQdcL+EC/5BFA4S5a2FeJE+bq3xFlmsk=
X-Gm-Gg: AZFdTZc01x5Sa7XFE/d9cAtTHDvCoTOlOKOUTMdb8oDD4j/m2UcHgSoUIZu1f/RSGzh
	E3pIa1052znqIMtF2ReUjiJ1YZJlVGfN1kfB9dEkd0gDgFtRawpmS7e8iLc3w8+tScD7uE85Yov
	X2Z88UMP0x3McIBtyR5zW62mNXw/o+KrOaQWWjNxlkDwADf4h917NfUAdsK6C+Pv9HzbPHMhdjc
	qtpLeEoGeSe2bjpkHvIYwYa4eP05VfmApsmdkX49eGEckxuuxHQsfJCgzdolEZpVqyLNmoRVFVB
	1lOacJ004jHbsCtHI5ZMC1M0RHqXuPnnyh0elFy68uByiOysyD4uAPn74496GlVR6QbYK3aWQbP
	yRXwJP0WWwYF4rkddTH8Psf4MBgy34fzhxY3o6dOFSfzIFVyXoAn1E7vCMNNNnMdaY72UZCbdqN
	nbmB4ZdZ+pJ033pjIDDxit32yRelBe2XrXUkMMDTBJzQwfZuDpFC51MrpW/FK/1uhpdKKHehu4e
	KTaCM+I+cUbhpPjZ+gxBlXAXkhas53HptwpkSMuubuEqIw0ae90+NddpTEDPLVtVoTdEMXRuff5
	cp6cRcUuCVlPIHMQAgIpGPAUZDnF
X-Received: by 2002:a05:6000:298d:10b0:4d0:6857:b96a with SMTP id ffacd0b85a97d-4e047fecc57mr9185813f8f.16.1796923553748;
        Thu, 10 Dec 2026 09:25:53 -0800 (PST)
Received: from localhost ([195.94.148.180])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be5b8bsm14916852f8f.9.2026.12.10.09.25.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 09:25:53 -0800 (PST)
From: Andrea della Porta <andrea.porta@suse.com>
X-Google-Original-From: Andrea della Porta <aporta@suse.de>
Date: Thu, 10 Dec 2026 18:29:56 +0100
To: Xiaolei Wang <wangxiaolei01@kaihong.com>
Cc: linusw@kernel.org, florian.fainelli@broadcom.com,
	bcm-kernel-feedback-list@broadcom.com, daniel@dragonzap.com,
	andrea.porta@suse.com, iivanov@suse.de, phil@raspberrypi.com,
	linux-gpio@vger.kernel.org, linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v3 1/2] pinctrl: rp1: use raw spinlocks for the GPIO and
 RIO regmaps
Message-ID: <axrhlJF_lA8KGaj-@apocalypse>
References: <20261210085905.3478639-1-wangxiaolei01@kaihong.com>
 <20261210085905.3478639-2-wangxiaolei01@kaihong.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261210085905.3478639-2-wangxiaolei01@kaihong.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_092555_690187_8EACBCF7 
X-CRM114-Status: GOOD (  20.17  )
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
> Not all rp1 register accesses are made from sleepable context.
> irq_set_type() runs with the irq descriptor's raw spinlock held and the
> driver also takes its own raw spinlock around the register writes. On
> top of that the GPIO chip is declared non-sleeping (.can_sleep = false),
> so ->get(), ->set() and ->get_direction() may be called from atomic
> context as well; they access the RIO registers through
> rp1_get_value()/rp1_set_value()/rp1_get_dir()/rp1_set_dir().
> 
> Both regmaps are created with the default spinlock_t, which becomes a
> sleepable rt_spin_lock on PREEMPT_RT, so a register access from those
> contexts triggers "sleeping function called from invalid context".
> 
> Switch both to raw spinlocks so the locks match the contexts the
> registers are accessed from.
> 
> Fixes: 4732f079cd19 ("pinctrl: rp1: Implement RaspberryPi RP1 gpio support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Xiaolei Wang <wangxiaolei01@kaihong.com>

Reviewed-by: Andrea della Porta <andrea.porta@suse.com>

Many thanks,
Andrea

> ---
>  drivers/pinctrl/pinctrl-rp1.c | 2 ++
>  1 file changed, 2 insertions(+)
> 
> diff --git a/drivers/pinctrl/pinctrl-rp1.c b/drivers/pinctrl/pinctrl-rp1.c
> index dd0e85c2ca33..1cc037e38eb4 100644
> --- a/drivers/pinctrl/pinctrl-rp1.c
> +++ b/drivers/pinctrl/pinctrl-rp1.c
> @@ -1693,6 +1693,7 @@ static const struct regmap_config rp1_pinctrl_gpio_regmap_cfg = {
>  	.rd_table = &rp1_gpio_reg_table,
>  	.name = "rp1-gpio",
>  	.max_register = 0xb11c,
> +	.use_raw_spinlock = true,
>  };
>  
>  static const struct regmap_config rp1_pinctrl_rio_regmap_cfg = {
> @@ -1702,6 +1703,7 @@ static const struct regmap_config rp1_pinctrl_rio_regmap_cfg = {
>  	.rd_table = &rp1_rio_reg_table,
>  	.name = "rp1-rio",
>  	.max_register = 0xb004,
> +	.use_raw_spinlock = true,
>  };
>  
>  static const struct regmap_config rp1_pinctrl_pads_regmap_cfg = {
> -- 
> 2.34.1
> 

