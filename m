Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53AC9606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 17:01:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=c7CcVgHs;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yA/ulRe9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=GMkIoLdkXFWap8qIm/63psJUBDnYjzwEJetmya4Hfik=; b=c7CcVgHsM4OCHn
	w3y553l5rHQlVfoAMqEe6vRC7Hf9KWz7fsD6X/ddNAKUXk7E6/5oMN3zZtmcJH1HIN+xAVnOYygEg
	7E+VswWUbyY5RLunMfujyuL8oUVe5c3OAuE3C18SoOzf3MaKukpjGd0m6kvFbG0ptSXDvD+uLeECo
	Rl+6T+68BSD5X+TOIe4WA5hVbr51aaZRYyyR1QcaqPBdQjJjOQaOCQ9W1o7R/rg7wzrSTBsaZgMFc
	H99szODt9Hff50K6DKzFA2vvAY/9fILt3tSsCm7+R31kV8ODMRQJrkGW5q8IDs20r2ob0Wp5Ra2En
	7vcK5PuUYTw+frAMXiPQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xayZS-00000009lAD-09p0;
	Tue, 08 Dec 2026 17:01:42 +0000
Received: from mail-dy1-x132b.google.com ([2607:f8b0:4864:20::132b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xayZL-00000009l7k-0oj7
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 17:01:40 +0000
Received: by mail-dy1-x132b.google.com with SMTP id 5a478bee46e88-3866a784546so1660432eec.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 09:01:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796749294; x=1797354094; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GMkIoLdkXFWap8qIm/63psJUBDnYjzwEJetmya4Hfik=;
        b=yA/ulRe9jL9ssE9kgMxThS/c28UhIlrqA4aDW5bQfe9nr6XNkBarM7V1HFncR5LeN7
         CRVWZbvk7Zm/t+e2u/1x6pjDlhC4QmrPkmqFFwKZxcHBt4/bUuFBXDQLqHXItkWYCtnQ
         AnN0VZinNOLX1bSoy5FwdFz47qtTwMEuh8cqW3tOMUwEvj3rd3xkV1BUlRYXnuKJMQeU
         jWkhZ4Zm/w4KRls6MrrLMX9QR0/C3o0JH+IQCNMxBdPkQAlKwCkn2oHL/tBhdF/e4+tu
         oUYq6ilFTh9Z4PD97JJW2c4gACmr1VSJZpGECNe+nMIvUph3LTi7ElPQRKGx4zV/svSc
         rfgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796749294; x=1797354094;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GMkIoLdkXFWap8qIm/63psJUBDnYjzwEJetmya4Hfik=;
        b=cwH1pO+YYnF13mfQeUybggsa1ORiwQhtpO4xGcUV/4tGwbfuKNvZaDXnYsBjRgDnTu
         pHOr7WKRztPhBnEXpF8emFPPOe7QBNLQCcxcaYoqBx6Zbco4pEd91VPjiCs8sC36Upy2
         LnvHoU27Lp1rk2JxPqxXZqc7rPB7Ym2Kg2ixbITM2w0HE6W2rsHjHquA7a9TUuR7e16y
         mUEkYFy3U433gODKqVTVXXltW1xvw+unHNm98jgB0vnrDPGbDjGSYFnzt4ffTGgX2EzJ
         VlIL17QHVnnUetIixBqSTf7lJkpv2QBHuA9vAHm7n7q/Br47Gmo2WegdfnZj8fEZzAnc
         AT9w==
X-Forwarded-Encrypted: i=1; AL+hErHv4i7YT7LljFdCjKT5tNo+IbhrymVFWgxN1MAUWyh5EWh+gjK9rNhLrTEjQkjlybwGPalcLEb7sJi/a9VodIYq@lists.infradead.org
X-Gm-Message-State: APuU4Z+WqYCynQB4BLGSNkdkAuQow6jPxR84ktbrBTh0LzaeLFgiMNIK
	CBFTWe+oDbYf2/g1SN/upotI7DJ6bJJzBkfbqDYRr6fLzICv9hV0zO30
X-Gm-Gg: AZFdTZcLCTed2GXP725v1mpuQe324gG/SYyC5NMV0UoAE2bJvKSMhxssEbmHAXFLS4g
	hGBCjz4MqOtJCG0RHemLMWvwYZ/bhHC2Y/t2a0MfRoCAZQjxnI1xzfw9cSKuok5c35ytTjhDBLh
	CQlEp00W4EnCofWKmKNf9ArFkE2+PfDRz+p3DVw6he4b9BAGmrA9OSEAOMuT4qmk7DqruJmnmN+
	YnW7PYEKT2J1LB161im22HG0ugWhSAtNBm86CjUzvxWmFyE2SbWVz2V6UpnSoLGVqfg8pLQsiYi
	mCFD002D8YirxpctzuvvS/Yyx2xCH50rAen2sO5Pg2bpF65ngUV682id73WgaiXWmYuP26PS8dV
	sdIOP50xVqwxRlx63crla+GZe2caOi12bsIjpWQsVEE7/0sqfCODzQ6AqYVTY+cAdjvkYnTE7wj
	FBIiQp3kVoFE6aGkye+ngx7339vhT/lKlb147VeEk60Sf9mbS9U7GckH8/1oVWQffMcKl2hnOZE
	TJn9WrJGjcBQSM5p+wirNvVoQvKb0eISArRd9wS39QeX2t3PzFtCofT3SLnK9LKipJstbOpGscT
	Rqne0h+Cffow47KKoc6Wz1DyuXhGeXB5zJoO3n6ISFg0iLrYfNtsUVbegfMSsZV7klcQ0l9/oI0
	=
X-Received: by 2002:a05:701b:221a:b0:1b5:fdd0:6025 with SMTP id a92af1059eb24-1b5fdd0622fmr179405c88.8.1796749294261;
        Tue, 08 Dec 2026 09:01:34 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6323d8esm53657877c88.0.2026.12.08.09.01.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 09:01:33 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Angelo Compagnucci <angelo.compagnucci@gmail.com>
Cc: Simon Glass <sjg@chromium.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Jonas Karlman <jonas@kwiboo.se>,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH v3 0/6] Add support for the Rockchip RV1106 and RV1103
Date: Tue,  8 Dec 2026 17:01:26 +0000
Message-ID: <20261208170130.1280475-1-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261208133033.2212023-1-angelo.compagnucci@gmail.com>
References: <20260729133609.3465563-1-sjg@chromium.org> <20261203145959.700574-1-weihong.guan@gmail.com> <20261208133033.2212023-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_090138_700024_77BAF733 
X-CRM114-Status: UNSURE (   8.30  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Angelo,

Thanks, that helps a lot. v4 is out:

https://lore.kernel.org/r/<v4 cover letter message-id>

I tested it on a Mini B from RAM with the root on the microSD card, so
booting from the SPI NAND and the Mini A setup are the two cases I
haven't covered; your Tested-by on those would be very welcome. Note
the NAND partitions in the Mini B dts are those of Simon's U-Boot
series, which matches your setup.

For the timer: with v4 the kernel should say "arch_timer: cp15 timer
running at 24.00MHz (virt)". With v3 it's "(phys)", and user space's
clock (date, clock_gettime()) can then drift away from the kernel's
when the firmware leaves CNTVOFF nonzero.

Looking forward to the Mini A patches.

Thanks,
Weihong

