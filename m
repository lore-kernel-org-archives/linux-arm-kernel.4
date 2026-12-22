Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B51B3606A336
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 12:34:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vi6Xg/LD;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TZzGIGdy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=0Z9YbPZjKMWUTPL7qBVJ7WJQosa1veZOGgE6jWLrIAo=; b=vi6Xg/LD3u6nTj
	sVKCf4nS3AQHxAyeL9Eyi821gi6l28aME53MhgZMU1inmeRfD2LiiPSPo0M0UQjElQUBBh4KYftkA
	JssIxxvnVrSHvearl7IiJ0lswW67YIFeoYlkPcME84I3NXuio9UOJU3id4EXWmIEDjLWBgzN5DBCR
	bUaxFxsYlaj8byq77mJFiRd72bnfAQZmTblKsivqO9X60+XUnoYmPULL8HSZl+Ftu7Q2BldH85x1H
	5zGqDr/TNVNqzFEC897CgwRg50dcnaq4WpBxCv73oMEu21nRvXtRwLoHIZUW81gL9eP85FRTrtC9U
	UUb5OjvH3F1x6uMY7bZw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfz4K-0000000Adik-0ooo;
	Tue, 22 Dec 2026 12:34:16 +0000
Received: from mail-wr1-x431.google.com ([2a00:1450:4864:20::431])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfz3u-0000000AdIy-3TIv
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 12:33:53 +0000
Received: by mail-wr1-x431.google.com with SMTP id ffacd0b85a97d-4f13ac1b76bso82258f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 04:33:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797942829; x=1798547629; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0Z9YbPZjKMWUTPL7qBVJ7WJQosa1veZOGgE6jWLrIAo=;
        b=TZzGIGdyoh4znhn0vEOGJj7yflXbiK8Zn6G8BZQ//fG0yK3jQtNsajzrh6hKME9VLa
         P3N8LKsd7pMQjWH5oc8nPDFg7vkDL/wtswxI//+AvfFnkJ1aiaJzC7g3Rpw9GvsTCobU
         M4qovR7Jd3r6KK1000zusJZrVQQyPmcvZRb4sGSmoozuPp83TAIuOUmJnDVTD6jya1Tp
         2Wm2JZy0W2Id9BM41ihmvkmYB+2wk1jLCgHb1CpByttX5Iqgb0XECcedFVIHxYAV8MuL
         dbEDNrIjymyZ9bU2SOfHlPrjaQ7J+aXEkIbMpEQw4pLj3ErUbnA95ClVjMSpUqLr8TKo
         rxww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797942829; x=1798547629;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0Z9YbPZjKMWUTPL7qBVJ7WJQosa1veZOGgE6jWLrIAo=;
        b=bUM+w/bPvilmmUNZjoQLUu0FhHpk3eLDscQbCkNCDTHRAcNQYHLdua9L7bt/f5egbP
         NOAg/J7je4nwpBv29To0L1kA9M4FVHkw+e2NiZLalqEcbCf+2AtqWPxa8weAJZyGmtZc
         LWwhvKInVZokNmHeoV+M0rQoWogwDHCil0PmqU2ixC/FPD0aHjf+1d1EL/sjs74NldUV
         EK2KdhCadpJxYEcWcfW8DV4V0Iot76U5DXtowOEZa/q5QxXPHhczvYU7gN8LPHkNxtEM
         jyONyndaiVN+2j0T9MRaGX/GlYRYO+k626yxVf1gVgbsGRjIhm7Pf/fTySdbFl0uV9fC
         nafQ==
X-Forwarded-Encrypted: i=1; AL+hErGJQMBG1kOCSLtJSFvINDFQXLo5gtz0VEdTS0w15HYJIKn2YluF/VeCtzOLq2In1vVBio3hMtapiotsfDdH57rq@lists.infradead.org
X-Gm-Message-State: AB4q+uEDXfvCStT8VA5eo99nUR9AcvUexWJ4jFpAc5eFcgXtg/FEuH19
	pO99Ym+zvsc4kO0Dplixa2BRU9sM8jX687IOSDgyuT0DyFhb8pIhfInF
X-Gm-Gg: AZFdTZe80dkb/+RsFM3SKWIpTrXipBHXil9qWjJq+Aa/1LZJI7qkXmPJPhm5Mnb22e0
	pZGOa3U5Nb93jdMvUFlgYpb+sPSWf6w6dW6cu+wdfhNHHq3sarsNKCaDZKluszr/11clAxQ6Sur
	Rt7ez35nsFansM0aHj7oDJHE724jrbmOHJv7JcIHpSDUpe/fcSRO1I2MRKb0SKOIslAgii8jkTC
	mj0SXyXbQQvWVnd8cMnYfKyJC+A4u1Hf0Nl9fvqFGJayjKXU/z3FvM0To32v2GFoVUM9I8xZ/mk
	b5dygD4CRpO5AcSr1cBAFY1tJtLpGeqsxAfrInUtQPrFM7cWvYFJCCruha0O7a7irFZUOup9Epz
	So5iiTjXAffAdQFRJWdv7jo2MbYyTQB3qN32Es4yKg05UAUd0BzutDO3KcOsspk0eOuw5ZiXLSY
	Lwys9B2F5jKsUpa/X7msB0QeWGhLpuOG3tCc7Ku7B/L9c5n+fmJIchnxWvaWSxs8Yi7Pzigwvgh
	h2e4+VQrm/nAB+W9beMP0GrYen9/Srwv3RSUjviG2whn6gW49d3KyFw+CZuQmYf61/jzKmNWXHx
	xZ35EjVdut/VJ3NvKFlVcn5vDJUqXtcDtiHpbyC8dia+U3xb+5Kdu23enm2tel6oEz3R/NrqHXf
	So1+jCFkzXCwDPFLpzR+F
X-Received: by 2002:a05:6000:2489:b0:4ef:f291:26b4 with SMTP id ffacd0b85a97d-4effe8b8e48mr3605151f8f.38.1797942828867;
        Tue, 22 Dec 2026 04:33:48 -0800 (PST)
Received: from debian.tailb81abf.ts.net ([213.152.28.84])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efa786d8b7sm18859168f8f.12.2026.12.22.04.33.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 04:33:48 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Heiko Stuebner <heiko@sntech.de>,
	Oded Gabbay <ogabbay@kernel.org>,
	Joerg Roedel <joro@8bytes.org>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	Simon Xue <xxm@rock-chips.com>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	Sidong Yang <sidong.yang@furiosa.ai>,
	Midgy BALON <midgy971@gmail.com>
Subject: [PATCH v12 06/09] accel: rocket: Count the RK3568 command stream in single entries
Date: Tue, 22 Dec 2026 13:33:38 +0100
Message-Id: <20261222123341.89205-7-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261222123341.89205-1-midgy971@gmail.com>
References: <20261222123341.89205-1-midgy971@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_043350_913365_3F29DCD3 
X-CRM114-Status: GOOD (  13.67  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

PC_REGISTER_AMOUNTS tells the PC how much of the command stream to
fetch. On RK3588 and RK3576 it counts in pairs of 64-bit register
commands, hence the (n + 1) / 2 - 1. The RK3568 counts single entries:
the vendor driver has pc_data_amount_scale = 1 for rk356x and 2 for
every other SoC.

With the pair count the PC on RK3568 fetches only the first half of a
task. A convolution then never reaches its CMAC, DPU and RDMA setup or
the final op_en, so the CNA never fetches weights and the job times
out.

Make the scale part of the per-SoC data, 1 on RK3568 and 2 on RK3588,
which keeps the existing SoCs unchanged, and use it for the regcmd_count
sanity check as well: the PC_DATA_AMOUNT field holds
(regcmd_count + scale - 1) / scale - 1, so on RK3568 (scale 1) the
count is limited to 16 bits rather than 17.

Tested on a Radxa ROCK 3B (RK3568) and a TaishanPi 1M (RK3566): with
the single-entry count a convolution completes with output matching
the CPU reference within 1 LSB (MobileNetV1 int8, 99.2% exact);
with the pair count it times out with no weight read.

Co-developed-by: Jiaxing Hu <gahing@gahingwoo.com>
Signed-off-by: Jiaxing Hu <gahing@gahingwoo.com>
Signed-off-by: Midgy BALON <midgy971@gmail.com>
---
 drivers/accel/rocket/rocket_drv.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/accel/rocket/rocket_drv.c b/drivers/accel/rocket/rocket_drv.c
index 1c569ed86..02aafe3c4 100644
--- a/drivers/accel/rocket/rocket_drv.c
+++ b/drivers/accel/rocket/rocket_drv.c
@@ -293,6 +293,7 @@ static const struct rocket_soc_data rk3568_soc_data = {
 static const struct rocket_soc_data rk3588_soc_data = {
 	.num_cores = 3,
 	.dma_bits = 40,
+	.pc_data_amount_scale = 2,
 };
 
 static const struct of_device_id dt_match[] = {
-- 
2.39.5


