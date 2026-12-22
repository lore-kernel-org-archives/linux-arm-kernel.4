Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40DEC606A333
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 10:57:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=p2TsrIdI;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YCt5Dm37
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=+eHB02GMI2u59dDuUPrDLy5bdlaJL7MWlqXnXL7E6wQ=; b=p2TsrIdIewQIRs
	ixdzOUQo78mzm80Eak3VaIOZ0Y+0tJ+rQe+6ozQaEdKYu5n1INEmpi4cmv6mxLHkKIAatJPt3wXMW
	GEO/lQjY/xqzSsRtOD31zOGD9RxcpFXin9pAnUu7bMRN8TLqnSkaiVelQsVCC7ohjmyWP9DRMDsWE
	uPCdpDA2vv8LgAWKB4T3rhjsglPP0t4VpPaaNfMidWoj6fGzHbMVJIiBCEO7Rao1BlLYkIBPP0tsZ
	/8Q/Mee7CWvow1toi9yrMmQus3rbV4BqGZLYf/WbZTO4rkBiZo/ncQUauNMeq82k8xcbnD5FpzXtr
	F0D5QUa//PKC8jXjrGPA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfxYZ-0000000ASSL-0b18;
	Tue, 22 Dec 2026 10:57:23 +0000
Received: from mail-wr1-x434.google.com ([2a00:1450:4864:20::434])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfxYQ-0000000ASME-22M5
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 10:57:19 +0000
Received: by mail-wr1-x434.google.com with SMTP id ffacd0b85a97d-4ee39ea767aso497359f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 02:57:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797937032; x=1798541832; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+eHB02GMI2u59dDuUPrDLy5bdlaJL7MWlqXnXL7E6wQ=;
        b=YCt5Dm37kJZZLkA/PAWB156jevYhRSsm9BGaCgiklpP9sanGoDc76Bswwv51OPHraD
         FpbWb8Oe9nMSzbMd9TBLLfxd5/Jbxl2uvWXLqsq/Q1EUJLNI0ItgR3w0QaZ24jmD6wZm
         1/L9c+aVfiCVfGNTLIuxBcz9VMjlZbv5dvd1ZV4xzSOfnC3DYq8GGVmPRQs8URryoQpt
         ZkG70/HB7MylW9loamzLZN5iq045KAOdGNfihTADlULoFWTR1uGMilfdtajRMPGf1Z/O
         JtL7ZC15UlpliWr2R9NGEenvynzi/SuOcr89tIh4+YPPrMihMgWRJdGij68QUGWblN+u
         HRsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797937032; x=1798541832;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+eHB02GMI2u59dDuUPrDLy5bdlaJL7MWlqXnXL7E6wQ=;
        b=kd1bqpc5RkJjWLS1FbIRVZbyANoFPQox2c0GXunMR1yP32Mq25L50gKF8Uf6SANQjb
         wbDvL4HWFIL15ZBCciuzOUdQws5UYx8bnEOKPnCfw0Rd21kptCp53fLxVR9WhYvkpgfe
         r2itzUO7raai9lyaEBKCxSPspepGx0Ex57x2gt/LXxfRY4L/Hqn6Dr+QK/DOEA92pBAJ
         t5UpJqPRtLjkD3hnZxe/Ckc9P5PEzJILHyxhJ1w4xWv2qkZCL4vZLNdn1BzL4hmw0V0V
         TZkjkHOUNCa9itUYkwDp6N8u4M1FZTjkYPjBe5dfxm+PNLSNqm+Z8B1xc2uAmFTlmVgU
         0Ahw==
X-Forwarded-Encrypted: i=1; AL+hErFDtFQRUax2xvRo89T7j4CQw2zc1/it02vHwV1wHB3ifGLv+xH+xqCUHp9PBSP5FA5RVoU9pou4J/sTOc1+HX9X@lists.infradead.org
X-Gm-Message-State: AB4q+uGuvW/f+DcIJu5XKi9wlQyVtxG3M4okoKQsVxd9tLdeQ6i+8zxp
	iXKd2VDAhf5ArSodE1YwcfUXfaCJ2UFKc3r8LtogG12iBHqgn327N4Gn
X-Gm-Gg: AZFdTZdK8yhYz5WOSyG2/yxokAF0eB+YS2h/zxrOIZDhQ6T6EsnSD+c0KopWrL4tSma
	TMqkpql+vHHaMF6NUi5+iVoc7g16tbQfjT3FFE3fInmYWlYhXbypJoztl3nVc5c8NoANTytvW+W
	ELuFgxkIaj4tKR5Lp5HIlR901GKxnJ/4x78594Up2gQYwyWu0+HyzoCE40J2HNvO3oHrhEg/EQf
	taIOGbMwh4StgtDbredzbk1nn2H2ncU1dNeTezhgHo167kD0om2PXDXnQKDgE5QqVtc4GV4hDCW
	ZM3xLPVoVFbHCHnjIqHUcbUuvbfXleqYLW8EsDREkDh1osX86zEYviVX3yVZ4u2fUcvGsnXpCm2
	Sx1upVuw+AACuPddDJC8JnlSGNfqrBD4/zDlTfZwGjcZUyESYaN1ytkDI/aOpgkvl3ramSFlgXF
	Upcq4JGf+AqDyFg5w5tubWm8P7RVNxNcCVRXj7Qok0xcmIvy5bJfd45qHy4empKMKDNCofQk1aA
	pr5qgg1/mbcpJFY7+tbcKJh4STBB4fESLT4srKZ1AkOn03A+LttRxZfeZ4CpqFc6iXKurPYAsbv
	0gHaSyv4nLlC54TyDEVaiIcpk0NFaUFwUo/jnMSnor3PIbJg+ePvQdnChFSyWnhuh/cgO7+jIFJ
	UiZ/GKkS1yH2KxjPYsA==
X-Received: by 2002:a05:6000:611:b0:4ef:fae8:75ca with SMTP id ffacd0b85a97d-4f00e1d9813mr2936278f8f.56.1797937032062;
        Tue, 22 Dec 2026 02:57:12 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff9fd21dasm5443184f8f.47.2026.12.22.02.57.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 02:57:11 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Marc Kleine-Budde <mkl@pengutronix.de>,
	Vincent Mailhol <mailhol@kernel.org>
Cc: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	linux-can@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: [PATCH can-next v4 1/2] can: dev: export can_flush_echo_skb()
Date: Tue, 22 Dec 2026 11:57:07 +0100
Message-ID: <20261222105708.1119102-2-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222105708.1119102-1-angelo.compagnucci@gmail.com>
References: <20261222105708.1119102-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_025714_567411_A39E84E3 
X-CRM114-Status: GOOD (  12.65  )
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

can_flush_echo_skb() frees all the echo skbs and counts them as
dropped. Only the CAN core uses it now.

Export it, so a driver can use it too. The next user is the sun4i_can
driver: on suspend, it drops the frame still waiting in its TX buffer.

Add its kernel-doc too, with the rules for the caller.

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
Changes v3 -> v4:
- add the kernel-doc of the function (Sashiko review)

Changes v2 -> v3:
- none

Changes v1 -> v2:
- new patch [Marc Kleine-Budde]

 drivers/net/can/dev/skb.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/drivers/net/can/dev/skb.c b/drivers/net/can/dev/skb.c
index 738d5968dfa68..33c1d2e5e9f29 100644
--- a/drivers/net/can/dev/skb.c
+++ b/drivers/net/can/dev/skb.c
@@ -24,6 +24,19 @@ MODULE_AUTHOR("Wolfgang Grandegger <wg@grandegger.com>");
  * the IFF_ECHO remains clear in dev->flags. This causes the PF_CAN core
  * to perform the echo as a fallback solution.
  */
+
+/**
+ * can_flush_echo_skb() - Free all the pending echo skbs
+ * @dev: CAN network device
+ *
+ * Each freed skb is counted in tx_dropped and tx_aborted_errors.
+ *
+ * The caller must make sure that no xmit and no TX completion use the
+ * echo skbs at the same time. A driver with BQL must also call
+ * netdev_reset_queue().
+ *
+ * Context: Process or softirq context.
+ */
 void can_flush_echo_skb(struct net_device *dev)
 {
 	struct can_priv *priv = netdev_priv(dev);
@@ -39,6 +52,7 @@ void can_flush_echo_skb(struct net_device *dev)
 		}
 	}
 }
+EXPORT_SYMBOL_GPL(can_flush_echo_skb);
 
 /* Put the skb on the stack to be looped backed locally lateron
  *
-- 
2.53.0


