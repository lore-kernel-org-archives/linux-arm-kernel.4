Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33C04606A321
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 11:42:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=00HcymKy;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=XYL2p3kl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:Date:From:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=RPzkjzoBXjJZ6uUD5iBnSkrQoxsCUGjM6VkNNMohO4E=; b=00HcymKybORTlmNzYBERaqQ3/y
	Lm68qHVEAeRHbNVh4gde3GI0fksWCdHJiZBwyfiZIbIENRyUHvCBJJDa48gRdVnW0J//HqEWLAJpv
	DiBbXGbCONYBatuA7vjHWglHW9Moek/0Q8jugmO8IxD6k5rL9wt+UyIy7TMnJrFGpAjpd+MccOwbQ
	QJYasS6oNSXXIQF2cM8AikE3ELy4vt35P9HM0NhqZcQenJJF30nE7CX0urugdef34bLyB8lWpce/y
	6GFmjgPje4qFrcMjctOOCFBg8RDrW35L0Sz0qC9TpYtHRe7iXQIkzQDZV0LZ6pogeabQwQGNIczLH
	xPHSgObw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaX6k-00000005Pd5-3ugv;
	Mon, 07 Dec 2026 11:42:15 +0000
Received: from mail-wm1-x336.google.com ([2a00:1450:4864:20::336])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaX6h-00000005Pbs-00hO
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 11:42:13 +0000
Received: by mail-wm1-x336.google.com with SMTP id 5b1f17b1804b1-4bb5b8ef642so34095835e9.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 03:42:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796643728; x=1797248528; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RPzkjzoBXjJZ6uUD5iBnSkrQoxsCUGjM6VkNNMohO4E=;
        b=XYL2p3klu9FYqZ/C6yjtYufXZd+LsfktH/iRe5B49VpcrQbKDEyPcxlAm5v1eqJvtl
         DGNHoSdbQPJsiis/6cnVSJcqOzUUIH/etQgXnXdiBqjeMrQI+GIHissczVpSW71jJaGw
         +pmHP8+ocAWdNghK9SfvZKek9shqF94r0BxuH3jn6i4fjt0IIGKLIUifvGNiGQhJK8qp
         Kwg3h1+/tr8Jj/jbPI/TwHYTspJ2u2SnPNuyXtCB9ARFQkJ+fit4tnr9CdCkZOJDW5DF
         2jT2l6wD3xXXDb8vbVAmFTOPji4n2cS/PYlVv8io6FX20SgbyUTXjElAdAGBC2V9lqQm
         wsJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796643728; x=1797248528;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RPzkjzoBXjJZ6uUD5iBnSkrQoxsCUGjM6VkNNMohO4E=;
        b=MOt7sAIfBgb80hR5bzm6/r8c8VC88bgrS1iSPra8LMOK6uJWu5lXjCPuJ1XLRC2fjA
         6iywyNFX4Aa4Oi7UmaxAkFAWuFanZv2fvRT1IAgfdaWKA8O91cpe8E0EZUxGkjW0Y6Z5
         A1eYk3q84r4KRpG+CLHw+6CIXNuzhMTESmNbWF+aLBfazHWJc4DM2xeo7PDmZ8TajKN4
         7qIgdQoWGba5Qm6fxQOyWWncS+NSRfdLMzDE1RAjhskzNAEQ9pz8I3luODK3xCDEXSQE
         z4KyJAGNW1sWaiEjRdwr9gJzsLd0wUfK9A441EALBamBvyI8ZmgQ2P3Xe6mimjJzSxgn
         qleQ==
X-Forwarded-Encrypted: i=1; AL+hErHM6PvdtFMujjOeUQnATb1H6MEAXz1ENfodJqBN8wkVqrFeOxlsGsW8dnAMeFQu9AoJjrj+POpNvFv1M15+KsKK@lists.infradead.org
X-Gm-Message-State: APuU4Z9CYFWeUTXcrlB4Vi6eyQA68kmf0uy2QUn4QYr92D4zuq4JZIyz
	KC35N+Us3+5k9+f8HsLrRL4VszxuIOY3rU1ZDAAGk+3BGsdv5iTdSrCAF//Lc4vGEU/v1poDj4z
	lEomDMHM=
X-Gm-Gg: AZFdTZf0b0xotvSQ84rNks0ApyAONE1bLl1onjlGvLoLL/eLBbEaCdOLIumTS59BHYU
	vroqkdrEes71dtXf3etbd3keNOP7XKGoP/KPvqRPBP+SPDpOyB6/WQyJeDtSgWhL72zJBX702BW
	SGX99nv/DSMtaiFXSBK6rV1w6vTLgu9sn3dKuLmvplxEcWBsC48IATvvMo2h6/YA2+sPMcXIxW8
	thc/7/vutzGj53jytfYqvq3uUb+FBydjLDeHnJiWdOdJFyCcbfrjccmUbLiurMGZlMhPqNrzstV
	r7XyLub8OIyXUT/TNc6Ba3A0NVwpJlBYr3h9hHHPQkQWetS/6NuBZIoeDyWlGpPVOwkDtJzj8wc
	85oRxjvI8pl0zVcKMga7/hWWw/w4fQFc/IXSitjvLxAtYYwNw9vHnxqnVb6nyi41MHXxAN311dI
	c3DODy7WGNWM/YdMlmaN44pqfAOuDHB+1DSIdviH8vr7XqKRxozZFfamOMopduTqQBxpn9uWnqv
	kZFYdae3vPYzbOWCHt21By3hESXIRfCFBzYUVQz8lZdwHFLSnbQdEf5Rh/rEAkWpC0biuZRr8+I
	tvn6hMMhAUNaMSJYRtX9UHhMTXQ=
X-Received: by 2002:a05:600c:46d1:b0:4bb:69f2:87f7 with SMTP id 5b1f17b1804b1-4bbeb8b07ddmr189962655e9.18.1796643728367;
        Mon, 07 Dec 2026 03:42:08 -0800 (PST)
Received: from localhost ([195.94.148.180])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00dafdfsm375028235e9.12.2026.12.07.03.42.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 03:42:07 -0800 (PST)
From: Andrea della Porta <andrea.porta@suse.com>
X-Google-Original-From: Andrea della Porta <aporta@suse.de>
Date: Mon, 7 Dec 2026 12:46:10 +0100
To: Xiaolei Wang <wangxiaolei01@kaihong.com>
Cc: linusw@kernel.org, florian.fainelli@broadcom.com,
	bcm-kernel-feedback-list@broadcom.com, daniel@dragonzap.com,
	iivanov@suse.de, andrea.porta@suse.com, phil@raspberrypi.com,
	linux-gpio@vger.kernel.org, linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2 1/2] pinctrl: rp1: use raw spinlock for gpio regmap
Message-ID: <axacgvjxg6M6vZZk@apocalypse>
References: <20261201090717.2470936-1-wangxiaolei01@kaihong.com>
 <20261201090717.2470936-2-wangxiaolei01@kaihong.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201090717.2470936-2-wangxiaolei01@kaihong.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_034211_057296_0078CB0D 
X-CRM114-Status: GOOD (  21.13  )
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

Hi Xiaolei,

On 09:07 Tue 01 Dec     , Xiaolei Wang wrote:
> The rp1 gpio irq_chip callbacks run in atomic context: irq_set_type()
> is called with the irq descriptor's raw spinlock held, and the driver
> itself also disables preemption/interrupts while accessing the GPIO
> registers.  On PREEMPT_RT, however, the gpio regmap is created with the
> default spinlock_t, which becomes a sleepable rt_spin_lock.  Writing a
> register field from that atomic context therefore attempts to sleep and
> triggers a "sleeping function called from invalid context" BUG.
> 
> This is reachable from ordinary userspace: requesting a GPIO line with
> an edge trigger through the GPIO cdev ioctl ends up in irq_set_type(),
> so any application using edge-detected GPIO lines hits it on an RT
> kernel.
> 
>   Call trace:
>    __might_resched
>    rt_spin_lock
>    regmap_lock_spinlock
>    regmap_field_update_bits_base
>    rp1_gpio_irq_set_type
>    __irq_set_trigger
>    __setup_irq
>    request_threaded_irq
>    edge_detector_setup
>    linereq_create
>    gpio_ioctl
> 
> Make the gpio regmap use a raw spinlock so its lock matches the atomic
> contexts the registers are accessed from.
> 
> Fixes: 4732f079cd19 ("pinctrl: rp1: Implement RaspberryPi RP1 gpio support")
> Cc: stable@vger.kernel.org
> Signed-off-by: Xiaolei Wang <wangxiaolei01@kaihong.com>
> ---
>  drivers/pinctrl/pinctrl-rp1.c | 1 +
>  1 file changed, 1 insertion(+)
> 
> diff --git a/drivers/pinctrl/pinctrl-rp1.c b/drivers/pinctrl/pinctrl-rp1.c
> index dd0e85c2ca33..99566a25ecb4 100644
> --- a/drivers/pinctrl/pinctrl-rp1.c
> +++ b/drivers/pinctrl/pinctrl-rp1.c
> @@ -1693,6 +1693,7 @@ static const struct regmap_config rp1_pinctrl_gpio_regmap_cfg = {
>  	.rd_table = &rp1_gpio_reg_table,
>  	.name = "rp1-gpio",
>  	.max_register = 0xb11c,
> +	.use_raw_spinlock = true,

Shouldn't we use .use_raw_spinlock = true on rp1_pinctrl_rio_regmap_cfg as well?

Regards,
Andrea

>  };
>  
>  static const struct regmap_config rp1_pinctrl_rio_regmap_cfg = {
> -- 
> 2.34.1
> 

