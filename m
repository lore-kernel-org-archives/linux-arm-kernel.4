Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A9F4606A684
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 18:30:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=H4iv+GV5;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dk7R+a6D
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Z0Yx6j0XtBBjz/PuCJAa82Oe1BXxBt/b0UJpB9oOWjk=; b=H4iv+GV58RNGnZ
	ZiVI0O9HDO8ae0xXy10iEXU3NOohbcWcMIsDvgRDxLOLpfwQin9rRNMArHbtGHArFKS/ONeT/f0Op
	s8m+9Fjh2zXPYefUq4w84hiUG2uZFz2piJqcQ5JP0MpHQn5y7zEgFcctFaNVsReNcNI06z2oBCR0o
	PjfJRqB04Bff5PbqRD6GWObL79at+4k4WSNbPJ0f2GD7petHuc3dp5pO+R2aAfur/ClYayBf59ml8
	JerzgSuMEjTP4f6DI3yV7ljUc2KjUShUIEtCn01tfTm9Z8hYAu75oGgAC/rEu9hbI7hsffEmFP5fq
	amWcAdca+gcdpfJUr9LA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdXHl-0000000BNBf-31T2;
	Tue, 15 Dec 2026 18:30:01 +0000
Received: from mail-wr1-x42f.google.com ([2a00:1450:4864:20::42f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdXHh-0000000BNAE-1xiD
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 18:29:59 +0000
Received: by mail-wr1-x42f.google.com with SMTP id ffacd0b85a97d-4ac08f4a0b2so775200f8f.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 15 Dec 2026 10:29:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797359395; x=1797964195; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Z0Yx6j0XtBBjz/PuCJAa82Oe1BXxBt/b0UJpB9oOWjk=;
        b=dk7R+a6D/IMEAVqHiWY/MDL/18ARHuPS8LZBS78YiJA/gLdBVQ7JtByrp6Jym51gMz
         bRIsh3ry3EUgUkfISkhM9Py3aI+ylicRyLtx2K7O2Mic7qw7MyKtkrHZkdZnLlHQMXF0
         CR2mBlLkKL2waBLzXQri/VeklklG1wNPFGjqd9rWqEwR2VRfubUllaNOZMHj6rLjf2Mw
         NdTdZR2Gsm+EJGSIZcTuXOSmU/HAET6sV1q5bnQAWpwg2kRkJLcx+EteDsz1TWOeXd2+
         3EgAZOoYBOYzPXd3/Re4vTOasaWpaLMwPCTSQM4UZ9fkavp91DQKGRG3r4FNSmimnt2D
         FEsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797359395; x=1797964195;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Z0Yx6j0XtBBjz/PuCJAa82Oe1BXxBt/b0UJpB9oOWjk=;
        b=MhjfycBD6Tq7gkw/ea4DQSZOs2s1SjuXJ8TMOrtUiw+XknmRWbsE0OEIWc13qVLMbF
         gFQdRIt07PUSquk62rxetiTlIBomPF3gCnWXpp2ybaeWjifWLDjNQGjVgYg44M5aEUPM
         a7EDtW+oIVLwVDv6fw8s9igOa7LaiKdiyFSX4zyO3QRIe6L/jCn6PCNvISfI6DNm+d1c
         77b+yY3w6n54DT/KvXQH8F1ePB5/WstQnfF9oQ84nPJKaainqquF+IblzNGyT00LYIKY
         knAEV7ymKC6D5fPyKRacOmwHquzi7R5tTLDo+SiEXjtQnpMJ07rWpifVuyawFPtAQTME
         BfaQ==
X-Forwarded-Encrypted: i=1; AL+hErEY8jQLyZhNf0RBms06GY7QFK1jSI8OH/jjA0zOds+ws+Kju+YDSgIPPUZLh5V2wYHnX7XS3Q2JLAGcgLf0x0rX@lists.infradead.org
X-Gm-Message-State: AB4q+uH/DKflq4bfekLC/Z1EJ+IMPLtrrB2ACiwzFas9FCg9S8L7TqDq
	fuF+yQxDoZWB7oz3HeleBqHdjWVQX8t/LfIDJ2WrpDowIIaSr4QlJTsh
X-Gm-Gg: AZFdTZfhB5hBaBXOiwZv5zMuohBxgJnbl3LRlHlxQp/cj7FD270BUBCYWDvRz/X8H+j
	ZXFQL/G/k6lKRZrgn2snVPAqLcdCDch/HN780Sf8hwW+F0u/3lIVECphBXkrS/rl29SbO1Mfis/
	cz5M7NnUXOe9trFOJsMdgwB1SGhATQJcimheShiT9WgWo/Y7jTv/ogR9oj8qFZ41bYeOr9TOTUp
	nFFNSnruIzu3CQITr71wM+ZQ5eEcNODelBO24Az31IjFWmCoKCG+o+9uCX9lzocL2cowp9rDLmv
	GdGrZnTuKOEqhJkOClfO6c33JhYqfwEkALTr7cUbxRU/CR6siIN3h8q7adtiunNmWPGaWXQWWQq
	o9AKUn4+XqlnUUS4yN4eQjqYP7QJdbIdw/1SRc0oMmYjJP8InwIkUjjQTZGJeVrb0cJtX36+fR4
	udzAMgDr59p3rEBrYKYctXwgP2DFrr2878O21DOMNi4vPef8IsNgPyZ4d6Teo+bzz1fHj6Mi0Mk
	z+2MWE8uVy4KOOhnf/SO8CUnXp41apAHlhps9PdLUhfKP/MloJzsUid5I2+2dYuP5bYLkXU8qw9
	roZNJqN8J+tZwG94CpvAdIWy6bXKDT4Z6NY=
X-Received: by 2002:a05:6000:40c7:b0:48f:bb92:c5a7 with SMTP id ffacd0b85a97d-4ea5d09630bmr122500f8f.9.1797359395463;
        Tue, 15 Dec 2026 10:29:55 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5bf52882sm119337f8f.32.2026.12.15.10.29.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:29:55 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>,
	Oleksij Rempel <o.rempel@pengutronix.de>
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Stefan Eichenberger <eichest@gmail.com>,
	Wolfram Sang <wsa@kernel.org>,
	linux-i2c@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: [PATCH v5 1/2] i2c: imx: wait for the interrupt handler when a transfer stops
Date: Tue, 15 Dec 2026 19:29:51 +0100
Message-ID: <20261215182952.2883404-2-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261215182952.2883404-1-mehmet.fide@gmail.com>
References: <20261215182952.2883404-1-mehmet.fide@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_102957_695349_DFF11984 
X-CRM114-Status: GOOD (  13.87  )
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Mehmet Fide <mehmet.fide@screeningeagle.com>

An interrupt handler that runs late, as a thread or on another CPU, can
set i2c_imx->i2csr after the next transfer has cleared it. Wait for it
when a non-atomic transfer stops.

Fixes: ddee1e5c8c39 ("i2c: imx: do not carry the interrupt status over to the next transfer")
Cc: stable@vger.kernel.org
Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
---
 drivers/i2c/busses/i2c-imx.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/i2c/busses/i2c-imx.c b/drivers/i2c/busses/i2c-imx.c
index fbfabceb29ac..ae2ff8689435 100644
--- a/drivers/i2c/busses/i2c-imx.c
+++ b/drivers/i2c/busses/i2c-imx.c
@@ -240,6 +240,7 @@ struct imx_i2c_struct {
 	struct clk		*clk;
 	struct notifier_block	clk_change_nb;
 	void __iomem		*base;
+	int			irq;
 	wait_queue_head_t	queue;
 	unsigned long		i2csr;
 	unsigned int		disable_delay;
@@ -769,6 +770,9 @@ static void i2c_imx_stop(struct imx_i2c_struct *i2c_imx, bool atomic)
 	/* Disable I2C controller */
 	temp = i2c_imx->hwdata->i2cr_ien_opcode ^ I2CR_IEN;
 	imx_i2c_write_reg(temp, i2c_imx, IMX_I2C_I2CR);
+
+	if (!atomic)
+		synchronize_irq(i2c_imx->irq);
 }
 
 /*
@@ -1848,6 +1852,7 @@ static int i2c_imx_probe(struct platform_device *pdev)
 	if (!i2c_imx)
 		return -ENOMEM;
 
+	i2c_imx->irq = irq;
 	spin_lock_init(&i2c_imx->slave_lock);
 	hrtimer_setup(&i2c_imx->slave_timer, i2c_imx_slave_timeout, CLOCK_MONOTONIC,
 		      HRTIMER_MODE_ABS);
-- 
2.56.0


