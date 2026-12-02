Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE37D606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 07:01:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4vEnyIM7;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T/yhOd3c
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=CtwMpfDBbE/0aWDmvzXsRMwo+/rVzDx4bEe8MBUP2jc=; b=4vEnyIM7fiaLc2FnF0ktogOkkr
	ypuyl/HydecKqYQDfR15Zzfvu1Nr9W61QvpuW+OZ9hLIdfOqZXwiCgDNZqV5XtBZKkYqVBWQX3Ui3
	S7o8l2zzvZtmTqof6+2W7Ku2NGrRWVCp4zZg3tbeGDasKLfylJqwIC26rpWvY40wyA/+vVF7SvT73
	5tvtj8/0iGYsK6Dp8VGq9ZiQExU17j2N5lzovSMC7Eelw7tjp7Olnw8voNIt8VQVrrJ7ZgEXKWPy9
	/CWtGs7YrC/p35wP6/1T/+6rCzgyEu7tYEMzYjR3Hq9gHxJPNG5trP5zBuJiSZKyf7PaWv5QOQ/2+
	4vJwVeyA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYeL8-0000000AScd-1pt1;
	Wed, 02 Dec 2026 07:01:18 +0000
Received: from mail-pg1-x535.google.com ([2607:f8b0:4864:20::535])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYeL6-0000000ASbD-1BjH
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 07:01:17 +0000
Received: by mail-pg1-x535.google.com with SMTP id 41be03b00d2f7-cdba1bbde0bso4996378a12.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 23:01:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796194875; x=1796799675; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=CtwMpfDBbE/0aWDmvzXsRMwo+/rVzDx4bEe8MBUP2jc=;
        b=T/yhOd3c5bLIPrVeWKASexSTR7qqYEpcK1tECI/p4Gct4wC8dbT6DVoh2OhnzEWMhV
         mkHbibb8LqiYrCeRhVK7YuhRaI6s/FJU4LLqO80h5nKCzP0xWjf5lopllCqOzmnsC1hL
         vPMoX3YnRmm/aLjsSV+xhcwYaN3FcAvM8q1Sw19GXYECjk9ktEu0VsBqGQQtuqwK7SyR
         zfpSt8JuML80zsPAf4be1pqpV9hknWkbvK+CvyiRmSrYVXj0uIsnFQiXi3ZWR96tQTfu
         lRqT7pIfoT5Sy7zsoog6hYR7M9VnRD5IBOds7TmeWy15H32dfYTPjCvVVVYMvVU7zJSx
         kxqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796194875; x=1796799675;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CtwMpfDBbE/0aWDmvzXsRMwo+/rVzDx4bEe8MBUP2jc=;
        b=zAJ6YQxQQ4HBWogk98YBo93sbh6r0DPT3OYS5+WgVgrwZ6b9WqHtKSZzk0+se/Gulj
         qt147DVSgINrLmfzCJ4qbehUrrPq+xCPB9d9Up8no2nKcHBmFxsNXuUtIgkDOmxTqvAm
         iA+kCHKoJvdBDhydwcxtszNbM6+xpRhs6TU1A/oj6RXsQdvWjnWfhq/pu+m3v1yVGojE
         L+7AeM2JQiUoEguX2ZUR1kNGdJjEEV5TpB4biVsWhxnXopmy9qc31CiI4pBQDWuG+Mck
         KP1GHOgLexKqoiWk6e997jlm8bOB7fEfTs0vkjSLX3hrJfj3cJsohaIomcsNJQAkW6Bp
         JEwg==
X-Forwarded-Encrypted: i=1; AL+hErFAMh03ndUgVTHPnn40YqM0jxsZRz/HJ8LziRaZJdSGs2y8QG0xCJyK0oQQIjxxgdFuHojDXtp1pLuee6j+oDXm@lists.infradead.org
X-Gm-Message-State: APuU4Z901aTySURlFbayfaVNnvcvysphWVoeS6mZKRsUxb2zSjV+L7hd
	Eoif2KQDqRwKAwhPSG/7d+Oa/hUVAVHuMUQY5JKPoldpH8Q51TN8Ymk=
X-Gm-Gg: AZFdTZdtxQ8Dnqm/lE2EEMlAnZwg+vbUOBpIUQv7pSlWbwacHfHNQBWczuOhEvjSddH
	WYX9MniZQyWNybrLsTLxDmp9jZkI6PUpsl+pMV6qwuhd1KfCUFMp0dw2CW2vgbTGWfxTuA05TgT
	QoAj87TalSIJFGNcMTAL2bCiEBqfbfoqqshXWxCU5xveS5EubdOOLUY7ckEPGwDn4K2t+aHtL31
	epKkuKZhVRn3+nHbkAf01nkpUzgkoeID0ODMm4hhGW575RC2xG5PNprm857HU5AkxSShW0OYjhn
	Bmzco59J7Inu4fsMxR/llV+sqHkh1o/5y438RXiOK5MrlBds+LLgs7YtWLec6JodWT4rGx5lHcn
	mqQ/oiOwhTFTKPztcDMbREutU08UHuOtF0oJSbCitIR6/TXMB8NvTykoh415cb2E/+eXiIX7s/I
	7oVnFwTL6R/tbghyvXr9NHDdrF9UQJac8FzxcG1O7Z7rHccTYbfR8myv7y1Ou6venb4hV6S8rS/
	JsRFtmEM7B5GtZVByJCpsGiH+39UD0AwlV4WjVL5Zfj9lnUL6D+Ec5ssdakTMKnWaEURQDsI+O1
	0TSoR2mNRSt590D1zm6Dc8qmvtwFpewZ9at3Gz87hC7fEhfRs8YbF3mQKG4IlocXNn6e
X-Received: by 2002:a17:90b:5109:b0:39e:21a7:5df5 with SMTP id 98e67ed59e1d1-3b41c92ca38mr39742435a91.24.1796194875008;
        Tue, 01 Dec 2026 23:01:15 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:cd04:33e8:ca6f:ad5e])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b4b0f482bdsm45824244a91.14.2026.12.01.23.01.11
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 01 Dec 2026 23:01:14 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Georgi Djakov <djakov@kernel.org>
Cc: Yige Jiang <yigejiang86@gmail.com>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	linux-pm@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2] interconnect: imx: Hold a device reference for main NoC QoS
Date: Wed,  2 Dec 2026 15:00:45 +0800
Message-ID: <179614499784.318.14935344223464085211.imx-icc-v2@gmail.com>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_230116_327535_7BF6D144 
X-CRM114-Status: GOOD (  14.17  )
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

imx_icc_node_destroy() drops the device reference held in qos_dev. For
nodes found by of_find_device_by_node(), the lookup supplies that
reference. For the main NoC node, imx_icc_node_init_qos() stores the
provider device without taking a reference. Removing the provider then
drops a reference belonging to another owner.

Take a reference to the provider device when assigning it to qos_dev so
that both paths own the reference released at teardown.

Fixes: f0d8048525d7 ("interconnect: Add imx core driver")
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---
Changes in v2:
- Updated the commit message. No code changes.

v1: https://lore.kernel.org/r/20261201183829.474c6efd48b8.imx-icc@gmail.com/
Review: https://lore.kernel.org/r/aw71FFXhTWEVqUm0@SMW015318/

 drivers/interconnect/imx/imx.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/interconnect/imx/imx.c b/drivers/interconnect/imx/imx.c
index 9511f80cf041..f930a947a622 100644
--- a/drivers/interconnect/imx/imx.c
+++ b/drivers/interconnect/imx/imx.c
@@ -124,7 +124,7 @@ static int imx_icc_node_init_qos(struct icc_provider *provider,
 	struct platform_device *pdev;
 
 	if (adj->main_noc) {
-		node_data->qos_dev = dev;
+		node_data->qos_dev = get_device(dev);
 		dev_dbg(dev, "icc node %s[%d] is main noc itself\n",
 			node->name, node->id);
 	} else {

