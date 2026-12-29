Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B53A606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 04:10:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yIe1Ct8v;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=gfeADYzn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=8msJ23n74jP85CXrAcxuzY8ijkmF2G2TI+R6bxMB5TM=; b=yIe1Ct8vIwH9+h
	gVjUg9xSkru8ODb5lvYd791qX+vR1jSQL+Cq9zbzFKBMa5kdcgojKf2IH4bxid8TSK39fKQtKM1KW
	4Z0+b6U25kEO3VfsO8I8oLmJPiHF74kPaK0F+5m1B6vM7TzEbNIFB1N0agoWV4XNic9EkZBgE5ZSK
	MoA0p4Oy853d+yiRyiEL+a5P1GmYn/gSH4skGop1nD5T/+tF+W70ipi/FG6RzyHkCuZApKP9cs8tk
	b0ZJ7OZfqD1yQSkXdOdnGQvtGvS1d1yUvXei/KQiLtsQrg+sJe/wdw2DNxIIrxWJ3nhoeP3SS2n3R
	kRwwaLPNSdZsGB1msnvg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiOXo-00000003OZt-1aWU;
	Tue, 29 Dec 2026 04:10:40 +0000
Received: from mail-pg1-x561.google.com ([2607:f8b0:4864:20::561])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiOXl-00000003OZE-0s49
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 04:10:38 +0000
Received: by mail-pg1-x561.google.com with SMTP id 41be03b00d2f7-ce14e1622d4so2408892a12.1
        for <linux-arm-kernel@lists.infradead.org>; Mon, 28 Dec 2026 20:10:36 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798517436; x=1799122236;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:dkim-signature:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8msJ23n74jP85CXrAcxuzY8ijkmF2G2TI+R6bxMB5TM=;
        b=gQZcLs/BG9FKXF9ezO5genLuHPXDsijXQEk2Mp6YU3u3RiBmwAXA8l7O+xZlaAzIAs
         anM/Xok1a9XKizfJxTSlfAFulV7+06x/qZof5tmsesIOL0rzHHAQ7Cim5s3/QdDKCnhW
         NW1ITF5uWbd0rkmePz0pbx5Yu2a8rfkNGs6G5Meh/XWp8Ik7GryxYPaP7IPCNy35qLxi
         NdjmNp5QoorZPpKZrGygl97k4Xc76na7XcSM37SLtlcHcT+xc1bunB+MFTU6P/6jsN8w
         5uCbVngV6+QuTmQcx2A6sM0vWhuyxrKjPz1hGa7ygxTcOcBAUrbfMSY2DiyUojlAovPq
         FVeA==
X-Forwarded-Encrypted: i=1; AL+hErHjGnTj2QVHbBEJja3qQuCMQw1wI+d1J2dkar51HCM96fZnRHHbmd0NKVR82cHsWcHoagtPqcD4VMT+8Dz0Q1Lm@lists.infradead.org
X-Gm-Message-State: AB4q+uEI9vy0oaNDWt700uzdCM6jiLgA/YgLbhXVtc7U9+7mh8kK5bmi
	uc9E1k5ja6BnF4boBoz9IHOMaP/yMPV/CDPmkEC9WfHkpHYC7+j5+MvAV0iRdWjPwjUtA0MrZlN
	t89vwOWabvudHTXA65JQDedn/Nho9cBGpk9AXqoqgHq4cPqzONP96FQ9QxuyLaszuVPh2UACgNn
	BDWcDyFe9fwKVpfNvHIuJNXHg9O+S6zJVFAniToKckCmx2vgzlUdT4zo0jBb3XO3YjeS2w/OPH1
	V0wdYpz33/w1s2UHh91Cy2TNgcKOgvIWrE=
X-Gm-Gg: AZFdTZcVNQerzd/9D9rR/pEjxC7JkeQU+HsKYady3HDbf9A+KiZxDsI3o8Kx9DX+/r0
	zPQEFO49moWNNM/GPrhyzcj/P+IJuxHT12IrFqsBcyN+s8yBljHpyPPklrqF4LfpZ3iITrPP9gN
	QgE/96K2HJV8YqRShAZiQ3gAzq6scO5D8hOU0M1xmy7Bvhf884IDOmB1m4+U5Z2j72f+qjSwMoJ
	JbM20LMpc9poqfJ3Nm7j3+oHNvLUFXinQDoOA+WZY0nE4uASNGRo3uB9pX8Zg+xaXg2Bhsb/KZh
	eCI5hDHLTu/Wp/3aNBWaVKLwWSjhwRXAaWTw5XAoQ+3kYE47ou/u0FNFbQPyC8UGfxZzlyiHvqy
	GVmFMo9Z6PGyXJ4Xyjq2RgjgYbU6g1f6iTub2NDib1nMxPXneXqpyQPHlTjR6Yqs9lYlRLHGfHf
	ALM3WogeMAavYkwrs94IEaO0k6fXVU7692Mu24NuoJhLQJoTN3fYA=
X-Received: by 2002:a17:90b:4c92:b0:3b3:8094:3221 with SMTP id 98e67ed59e1d1-3bbbb9d8dc8mr17075570a91.59.1798517436128;
        Mon, 28 Dec 2026 20:10:36 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com (address-144-49-247-94.dlp.protect.broadcom.com. [144.49.247.94])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3bcb8afd1a1sm351723a91.0.2026.12.28.20.10.35
        for <linux-arm-kernel@lists.infradead.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 28 Dec 2026 20:10:36 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8f24493769eso3104398b3a.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 28 Dec 2026 20:10:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1798517434; x=1799122234; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8msJ23n74jP85CXrAcxuzY8ijkmF2G2TI+R6bxMB5TM=;
        b=gfeADYznokwWiZWw7FOc6ewpqIk41mxRH8dqRdGa1Vze1Gd110gBAldzLiuAv9XWj+
         3nDsIcGAIAFHcoNTzsrk+Y/8uJKN9GDTMVlx/1YNh3dnaRRP0rkY1whtXxRmMQmJZ1WQ
         HjLnaAEq/Mzp1KbNdqKmKBtfvEznWKwVix/JA=
X-Forwarded-Encrypted: i=1; AL+hErFlgmMANUhRe7CWgY9pI39NjmKKPtLXoG7Y3LHXv4VPYSJXr2sN2owqmi28DhGYboMvOLMrggP9uYL2Pb2+a8qV@lists.infradead.org
X-Received: by 2002:a05:6a00:b41:b0:8f2:3ad8:43d4 with SMTP id d2e1a72fcca58-8f274d8aca7mr16903416b3a.38.1798517434185;
        Mon, 28 Dec 2026 20:10:34 -0800 (PST)
X-Received: by 2002:a05:6a00:b41:b0:8f2:3ad8:43d4 with SMTP id d2e1a72fcca58-8f274d8aca7mr16903398b3a.38.1798517433770;
        Mon, 28 Dec 2026 20:10:33 -0800 (PST)
Received: from fainelli-desktop.igp.broadcom.net ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246253116sm21658198b3a.25.2026.12.28.20.10.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 20:10:33 -0800 (PST)
From: Florian Fainelli <florian.fainelli@broadcom.com>
To: bcm-kernel-feedback-list@broadcom.com,
	Cheng-Yang Chou <cheng-yang.chou@linux.dev>,
	Florian Fainelli <florian.fainelli@broadcom.com>
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	Ching-Chun Huang <jserv@ccns.ncku.edu.tw>,
	Chia-Ping Tsai <chia7712@gmail.com>,
	yphbchou0911@gmail.com
Subject: Re: [PATCH] firmware: raspberrypi: Fix unbind use-after-free
Date: Mon, 28 Dec 2026 20:10:32 -0800
Message-ID: <20261229041032.3481680-1-florian.fainelli@broadcom.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217163752.27095-1-cheng-yang.chou@linux.dev>
References: <20261217163752.27095-1-cheng-yang.chou@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261228_201037_240706_8662C669 
X-CRM114-Status: GOOD (  11.03  )
X-Spam-Score: -3.4 (---)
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Florian Fainelli <f.fainelli@gmail.com>

On Fri, 18 Dec 2026 00:37:27 +0800, Cheng-Yang Chou <cheng-yang.chou@linux.dev> wrote:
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
> ---

Applied to https://github.com/Broadcom/stblinux/commits/drivers/fixes, thanks!
--
Florian

