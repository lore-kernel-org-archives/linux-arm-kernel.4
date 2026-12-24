Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED191606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 08:36:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=b6peiNJt;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wauAxK5F
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-ID:Date:Cc:To:From:
	Subject:Reply-To:MIME-Version:Content-Type:Content-Transfer-Encoding:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=JXpE4g2xNJUlCEHoSx2Rr3oCA5kZjDWMcjHPaGWRToM=; b=b6peiNJtbObjPz+KRGjRCCHSe4
	678Mc3zRBp2uRjkTVOP4L/Sq85z7UrLPDTY0xUwQRSpNIl4P38alA6j5AfLi9WAv7JGQE/E9VVDN6
	A3iWCkx8NDJNk5FFqidqZ431wj2JGDtWspUQOPfonH8ouA8eKGVnx6uCyz59+UY5BfXfFhsntdR2v
	X5XgrKnbAEs0fqonmXQ629iBN9BYHYpGyD8InD+t9EgCtCe3chY6+nAg8/03TisYelurLAFFFy4NJ
	ioNx2Ss+7BWETisW4RRU8Li/8duGKhskGJjrm8odJ3XoHP5DotUUi0F/1RaseZNv8TLenf8VRL840
	V/r8pQ1g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgeIv-0000000Eh2q-3oKY;
	Thu, 24 Dec 2026 08:36:05 +0000
Received: from mail-pj1-x1033.google.com ([2607:f8b0:4864:20::1033])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgeIt-0000000Eh2F-19En
	for linux-arm-kernel@lists.infradead.org;
	Thu, 24 Dec 2026 08:36:04 +0000
Received: by mail-pj1-x1033.google.com with SMTP id 98e67ed59e1d1-3b413d04c93so1630458a91.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 24 Dec 2026 00:36:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798101362; x=1798706162; darn=lists.infradead.org;
        h=message-id:date:cc:to:from:subject:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JXpE4g2xNJUlCEHoSx2Rr3oCA5kZjDWMcjHPaGWRToM=;
        b=wauAxK5FiTkxGkfiDzSmKeyLn8RmvYz++Z/VztVf03Gq/JeSKeMLGGQwhxmGlSPHs+
         tSdYR7wS1irpkyxTXOVzKGQaEjchRni4fBdG0qXYegpesJP+uWonkjhhiOWoDgtmEBCd
         CaErHTkzthfCZyyObQf1lZAkrq5KcxntOukOtxJ2EmGBFNJFo6YBcvZwhDi+lW1JYnDn
         C1UfymGEuopcDoW1wSXMlK1nsxchyEVS9ao1JrD4nwIDN+Hy1MXx3keBkB4hACA+9/w2
         VRhlZhSz+yBs1jwqOQDiPnx2Y5VXyuke/yyw2wx2Hl6XHaFFCsVAQPAsbcfRnfcUO2py
         7VVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798101362; x=1798706162;
        h=message-id:date:cc:to:from:subject:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JXpE4g2xNJUlCEHoSx2Rr3oCA5kZjDWMcjHPaGWRToM=;
        b=ATMKTWK5kkClpOK4l/Texz4cAzE+VFagrD38WY5wkYkSjvhdAqIPpoC+SNZjenCG17
         nCVjgsDOfZV+RrRvUE0tmumM2W5Z5gCNWXug6cU+F63dmM9M+ID6ogS/oqcdWOk20jCV
         G2ZirPyRDkGdA1U73SUIPpM2OWM0urBGxAxLRReABWzYyOaIwpUoVcDobIqXli1P+Wf/
         VyVmpo3XgkpU2Ly4ZGMtURyJUgFNODHZ9Laouayyo7dykLJkOR8tf3Ej8dzYzsfEe08g
         oAslemKiNiYRQRDYegrvFeeQB+g56iaZqhHylDuNUVB4pj/+r0wbMR7OfLzYh2kdJ7k0
         tz6A==
X-Forwarded-Encrypted: i=1; AL+hErFXTFaM6GGR5Gn1SXENa+G0ohupyvcCpQLJ9OZod49U8qpUTt927R9t6j9L7A44pC7O3KjzeghbmAlWuKqZIbnB@lists.infradead.org
X-Gm-Message-State: AB4q+uEEeYlWh3PbuNK/wk1xEKBk4YvXjSqRLj5oSip8j/eB60PtuJlv
	r4Bu/y6mUVlyOfWKqmC71mq5pTXjY+sW1yW9eqr12NqkHumpKJAJ1xjY
X-Gm-Gg: AZFdTZebRQFOKG9IWsHkdsuDugXJZ5FyizUUhQkZ+6csOhI6+SvlXkHoGwA1wqhGbNv
	9kxPBq2CeMy45aP4UA6uIVw4KdyYF70N2e1OU1wNpPplIcpb78uxdErXzevw6ioesaNPT38mZIf
	ljueiB+C7m2WT+soC9qXe6kmf2elDuHoDEVMMc2ZgzO4//P/g2bvqGsmpeQ/ur2Pe55HZRFH5TI
	67lYWMSuRYD5aiBgJrNMsCzaCm28IkABhD3E1xDWWtFC7sw1nCZWcBWLeM6IwFo0gRSqapjNyy8
	MK1/SwB5D0F8A61+02EJnafx21HjQLGFSPJmn3mPkHMX42qsId5pbKHdQXS1TkTFGqtd8dXlHUi
	DWy2aKFjeGOwjupjLJ6wUHNIAAy7Tm9C8X2CsRq1Z5IT8Li4xtXX8h79XAxxlnXFd6ZqUmhgba2
	FYS5b/2rAlGZJg4ZMC26kVRpNTW79oWLpX+Rz18D7leYLgPykmPChL3kN8C+pVxgnL+okfqzYBl
	o3SkTEYH3rdHXHx0BmEmcByfxuF1a97l8hDhOiLzKHBkT/YXzdajpTJVz8ayFjvImnzfXf+KAhy
	X6JrDQT9ENdCU3myJNY1LwWFK/4E6PZ86cP7NLK80xB3jiuo16ZD4DlL5uc/2g==
X-Received: by 2002:a17:90b:390d:b0:3b3:c4dd:5437 with SMTP id 98e67ed59e1d1-3bbbaebaecamr7778874a91.5.1798101361940;
        Thu, 24 Dec 2026 00:36:01 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9afd23eb2sm26539327a91.1.2026.12.24.00.35.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 00:36:01 -0800 (PST)
Subject: [PATCH] i2c: mxs: do not lose the PIO write timeout error
From: Alex Guo <alexguo1023@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>, Frank Li <Frank.Li@nxp.com>,
 Sascha Hauer <s.hauer@pengutronix.de>,
 Pengutronix Kernel Team <kernel@pengutronix.de>,
 Fabio Estevam <festevam@gmail.com>
Cc: linux-i2c@vger.kernel.org, imx@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Date: Thu, 24 Dec 2026 08:35:46 +0000
Message-ID: <179810134672.3851652.11375953707023840426@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_003603_313506_3D89D8A1 
X-CRM114-Status: GOOD (  16.20  )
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
X-Spam-Status: No, score=-13.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1
X-Archived-By: <archiver.kernel.org>

In the PIO write loop of mxs_i2c_pio_setup_xfer(), a failure of
mxs_i2c_pio_wait_xfer_end() only breaks out of the loop. The code after
the loop then sets ret = mxs_i2c_pio_check_error_state(), which returns
i2c->cmd_err. For a plain timeout (CTRL0_RUN still set after one
second, e.g. a target stretching SCL or a stuck bus) no error IRQ bit
is set, cmd_err is still 0, and the -ETIMEDOUT is replaced by 0.

mxs_i2c_xfer_msg() then reports the failed write as successful and
skips the mxs_i2c_reset() it does for PIO errors, so the next message
is started on a controller that is still running the old command.

Jump to the cleanup label instead, as the PIO read path already does
for the same failure, so that the error is returned and the controller
is reset.

Fixes: 29faeb388a1a ("i2c: mxs: Rework the PIO mode operation")
Signed-off-by: Alex Guo <alexguo1023@gmail.com>
---
    
    Similar fixes:
    - f8160d3b35fc ("i2c: ocores: generate stop condition after timeout in
      polling mode"): timeout in polling-mode transfer path left the
      controller/bus in the transfer state.
    - In this driver the PIO read path (:428, :440) already uses
      "goto cleanup" on the same wait_xfer_end() failure.

    Build: Compile-tested with x86_64 allmodconfig: drivers/i2c/busses/i2c-mxs.c.
    
    How it was found: by an LLM-based static analysis tool that starts from
    existing bug fixes and looks for other code with a similar bug pattern,
    then confirmed by reading the code. It has not been reproduced at
    runtime. Compile-tested only (x86_64 allmodconfig); not tested on real
    hardware.

 drivers/i2c/busses/i2c-mxs.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/i2c/busses/i2c-mxs.c b/drivers/i2c/busses/i2c-mxs.c
index 0e634c23919b..e3bb12dcee35 100644
--- a/drivers/i2c/busses/i2c-mxs.c
+++ b/drivers/i2c/busses/i2c-mxs.c
@@ -533,7 +533,7 @@ static int mxs_i2c_pio_setup_xfer(struct i2c_adapter *adap,
 			if (ret) {
 				dev_dbg(i2c->dev,
 					"PIO: Failed to finish WRITE cmd!\n");
-				break;
+				goto cleanup;
 			}
 
 			/* Check NAK here. */
-- 
2.43.0


