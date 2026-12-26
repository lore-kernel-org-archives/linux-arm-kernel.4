Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E76AB606A322
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 26 Dec 2026 12:19:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bZjYzYey;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=JpxOkeVu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=5uoGhjqO7hngsdjyech305E4cMSOnv29DfOjIsVmy8Y=; b=bZjYzYeyrXe02vEsTr40kVJMfm
	VfnMRvJjEMbjibeZDfiijkrNiS3wfoZ4DOhSkITj+qaHp1fc8et020HcsaHpH2C16RLmmBP/0smai
	CGcDmkpDoaOYKqUXAMQE6GQ4dIFcUVMdG4vNkS2w+q2lDKBJG1PGdYFrDyUI/Q1tA4H8Hs1WT5Apz
	PoCrH81KKerfqC14d2u3hXP6DHT6QC1UBbKjSB4CLpu342ISKwHN/UYaxX4iRlpTeHVcaNtllIs0Z
	V1hSBLk7Zdej8Qlab6c54iOWCEX74BvVrPgid0w8cXT9T1YZf2TKFtvycKrNJdzSwTonhQJQ+AF0i
	3To6ioUA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhQkC-0000000HQRq-0ysf;
	Sat, 26 Dec 2026 12:19:28 +0000
Received: from out-60.mta0.migadu.com ([2001:41d0:1004:224b::3c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhQk8-0000000HQR8-0t95
	for linux-arm-kernel@lists.infradead.org;
	Sat, 26 Dec 2026 12:19:26 +0000
X-Envelope-To: linux-arm-kernel@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=gQv7QrGLz2laPQZo+KhK6ULUuCIjqXIBsRqLByVLLzQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798287559; v=1; x=1798892359;
 b=JpxOkeVuDf0Dd5WPeAak4sHCQmDkcDkNd8Np11uPUx8sW1gPelkZUlU/B5+QyJe/Aar9IrTf
 dKOeukHEAWI3euO7SLsWTDQqVw+ahfPpSw76twENezLcZ7MWhISO86a8LBLmhsBIEONvbKGuD7o
 ZRpQfVnFGvEeLKZjZu8+nU9Y=
X-Envelope-To: linux-arm-kernel@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 36d7a2fd7691c6f7;
	Sat, 26 Dec 2026 12:19:19 +0000
X-Mizu-Trace-ID: 36d7a2fd7691c6f7
X-Migadu-Flow: FLOW_OUT
Date: Sat, 26 Dec 2026 20:19:08 +0800
From: Cheng-Yang Chou <cheng-yang.chou@linux.dev>
To: Florian Fainelli <florian.fainelli@broadcom.com>
Cc: Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, linux-rpi-kernel@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, Ching-Chun Huang <jserv@ccns.ncku.edu.tw>, 
	Chia-Ping Tsai <chia7712@gmail.com>, yphbchou0911@gmail.com
Subject: Re: [PATCH] firmware: raspberrypi: Fix unbind use-after-free
Message-ID: <20261226201832.012e@ccyhp.duckdns.org>
References: <20261217163752.27095-1-cheng-yang.chou@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217163752.27095-1-cheng-yang.chou@linux.dev>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_041924_797861_FB1029C4 
X-CRM114-Status: GOOD (  19.81  )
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
X-Spam-Status: No, score=-21.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Florian,

On Fri, Dec 18, 2026 at 12:37:27AM +0800, Cheng-Yang Chou wrote:
> rpi_firmware_remove() drops the probe reference before the devres
> actions run. If no other consumer holds a reference, struct rpi_firmware
> is freed and devm_reboot_mode_release() then unregisters the reboot
> mode embedded in it. Unbinding the driver on a Raspberry Pi 5 with
> KASAN shows:
> 
>   BUG: KASAN: slab-use-after-free in blocking_notifier_chain_unregister
>   Call trace:
>    blocking_notifier_chain_unregister
>    unregister_reboot_notifier
>    reboot_mode_unregister
>    devm_reboot_mode_release
>   ...
>   Freed by task 211:
>    kfree
>    rpi_firmware_remove
> 
> Drop the reference from a devres action registered before the reboot
> mode instead, as the posted patch [1] did, so that devres drops it last.
> 
> Fixes: 8baa5912e76a ("firmware: raspberrypi: Add reboot mode support")
> Link: https://lore.kernel.org/r/20261110-rpi-tryboot-v6-3-56f680ef4734@linutronix.de # [1]
> Signed-off-by: Cheng-Yang Chou <cheng-yang.chou@linux.dev>

Gentle ping, thanks.

> ---
> Based on https://github.com/Broadcom/stblinux/tree/drivers/next , commit
> a2227d. I think this came from a merge conflict, but not sure.
> 
>  drivers/firmware/raspberrypi.c | 6 ++++--
>  1 file changed, 4 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/firmware/raspberrypi.c b/drivers/firmware/raspberrypi.c
> index 96bca4aaaa10..73f0462f32cf 100644
> --- a/drivers/firmware/raspberrypi.c
> +++ b/drivers/firmware/raspberrypi.c
> @@ -391,6 +391,10 @@ static int rpi_firmware_probe(struct platform_device *pdev)
>  	init_completion(&fw->c);
>  	kref_init(&fw->consumers);
>  
> +	ret = devm_add_action_or_reset(dev, devm_rpi_firmware_put, fw);
> +	if (ret)
> +		return ret;
> +
>  	platform_set_drvdata(pdev, fw);
>  
>  	rpi_firmware_print_firmware_revision(fw);
> @@ -425,8 +429,6 @@ static void rpi_firmware_remove(struct platform_device *pdev)
>  	fw->pmic_dev = NULL;
>  	platform_device_unregister(fw->rtc_dev);
>  	fw->rtc_dev = NULL;
> -
> -	rpi_firmware_put(fw);
>  }
>  
>  static const struct of_device_id rpi_firmware_of_match[] = {
> 
> base-commit: a2227d693bb80e4aed6e5f9293e4a8722db7ca8f
> -- 
> 2.56.0
> 

-- 
Cheers,
Cheng-Yang

