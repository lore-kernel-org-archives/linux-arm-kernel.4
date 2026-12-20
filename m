Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5F9F606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 08:44:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=C+RC5SFu;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DQaJvcUW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=3JArR7TLhI9+dCP4VANBWiBiMLISYYyGrXC6rdGYZBU=; b=C+RC5SFuYWRzt2
	fyE264OQ+9g44ymSIv5q1pGC5/xxY1pnPjCG1BxpC79Iue1jcGtAkaKfDfHOqPxnAJ3hy+1P/ClVP
	3KbMyg5mlpKEv2RSQVButSJy0s3Z0UTY6HncjvFcCdRJN/tyOltwFOJvI4ArTtv0D7yFdqoQistJp
	MISqSPY5PM61IeQJG+N2QOjoaLurqMjMtXlFF1IakGG/5garBkHZkX177AlVMSXE++kNLtWE5P6u+
	/VmvolpfXL5KB4p/GTloKiz98+fV6WZgURP/jvPTmBXRisED+XKAnfZJM4vvaJe+tbVmwSfna+zD4
	RMr9Gq+4656HE7vIrMhA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfCWw-00000005sLM-2lpa;
	Sun, 20 Dec 2026 08:44:34 +0000
Received: from mail-wr1-x42e.google.com ([2a00:1450:4864:20::42e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfCWt-00000005sKN-42kQ
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 08:44:33 +0000
Received: by mail-wr1-x42e.google.com with SMTP id ffacd0b85a97d-4ed488691d9so1386426f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Sun, 20 Dec 2026 00:44:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797756270; x=1798361070; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3JArR7TLhI9+dCP4VANBWiBiMLISYYyGrXC6rdGYZBU=;
        b=DQaJvcUWSMgBgDaxQ/DIHxxAfu+8dV+wUArpmMfnOalU4fbAYLjj6OSYmGxsi8gX2W
         0mdEoyfmCO7tZM8ZtJTJ/oQ+vjUP63CmIF1vtouVraphBWxYNtMT0egKPgYGEKhBFVeg
         K6wx+7eCETwIa2aJ9weWQZagTCuS6XO+cdLlT3Fu/+kbPlUnU6gUdlGWtnafSna4e3uD
         yFwaOkCVMgr8JQZKiEwPS/OOkJcpzw+PCO+8vnUwcwvn5KL/xv+A6y5oFUNusa/IdsnZ
         LWlLag2Ejk2pg2ONPqqi+HIeP3YTlUmzkObyRrmr7G1mSmKgyl6i4Wl7VOnJto4WLtKV
         /NPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797756270; x=1798361070;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3JArR7TLhI9+dCP4VANBWiBiMLISYYyGrXC6rdGYZBU=;
        b=hQ1VQW9JxCKh0VsuBqgB1v0K12DHoZSk28KmM2tD6vO52AanWkw818q4bOgG5WNzXJ
         9clEEwUrV7b11wCoMM7i7oHw6O2y3E1g1bDeTzY3zNMIOGp8z0La6rVNJCzzCY4OADhO
         PJwuz1Ev4pcgZsJz0jm+ouEpjj/r5ZumRkitzN1LPnYc6NoHlelaFGyjiimxNRG8a6/T
         fR39Fq5uruUL1kXsUh4mtkb7mDXtR8CKfynj7PYYnJuuLvcNa+Yt21ZsfzXpVn8QyuQh
         PhNxWqMhI++rc+B4/Q6qYgaspTwnz9iq/vsIAKrsPyVT2vA3C2cp9zhzQ/VKzcdWN01M
         BoPQ==
X-Forwarded-Encrypted: i=1; AL+hErFI3Jf2wrgBu2TdYxi9xFB4lu2FZTpJZLjhyqIk3Zt41syEJMk9MnIB3OAkB/iLaWfZjfVd4oRH5G+RCfzNp34g@lists.infradead.org
X-Gm-Message-State: AB4q+uHMxCgHaKySCcdWF4O5d8tkH8/PEIeoIFEnZ+8KZebA/bH9VhVi
	BXStqFttyXUA+RZBK/Dh74GS66D+CAqtlTrz4+CcjgdJpQgmNyE1vNgyPzNnoN+2
X-Gm-Gg: AZFdTZf6AZr8fsIcIHUjSLRKD7g+IaXBiE8p2ltiSP3NaF0e/r5CLM2M0xomMZUzvWW
	1XYns4LpfzjChAvQexJQyczR03SElu3EJPf4eTPgSUmYPpOjV465yEcJwA0mY3+LbsyzRPMFBSo
	EL18P2nlr49V2eZ547jjoCfpFM/HuaotgYXPsNbLfL1q1Ebz/MGxu87x72dYbrwJuLbHw6fORVL
	mbHn+CFx6q7L0NceGaRUKpo/2RICTw3HcF8OBmWS6smnfil/kDbJz0JTWsyV+WuKwUPs334ttLD
	KbbX3+S7/hLFndQc6+TaZbqzJMFnQFpx18qdFWMcPttKIINX2LXxPm8Y0BwMEnjvSiceFo//ikN
	y0YSSU9t76jCr47r9DOoK+SYHHdPndjRXWVfbm2pW1R+Z0pDzXMO2HVxINcCLHQUDK0U3gQxAWB
	IenT0ytubWfBJfBjXkRghkIQk0pRydzePYzsszwpecnIgh+u7aq23unf9kiDb+8YtCT+PaPDTxW
	qvMALB6LiSZUsKQSHMx/qS3rG+GZmFbYgB+VIqZ6aCzzbZPJVjc936G1xYhBmg/mP2ctOUZ0w1O
	AS4epVQkSt+2Zsg8Psl6MA3dgCd6PFCp5lHJcTyp8npIObjQ9yHdH3qyZPhpuptjFeHPymuq
X-Received: by 2002:a05:6000:4304:b0:4ef:6d76:b6a with SMTP id ffacd0b85a97d-4ef6d76156fmr4904826f8f.27.1797756269948;
        Sun, 20 Dec 2026 00:44:29 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef902c4529sm4703466f8f.28.2026.12.20.00.44.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 00:44:29 -0800 (PST)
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
Subject: [PATCH can-next v2 1/2] can: dev: export can_flush_echo_skb()
Date: Sun, 20 Dec 2026 09:44:25 +0100
Message-ID: <20261220084426.3333841-2-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261220084426.3333841-1-angelo.compagnucci@gmail.com>
References: <20261220084426.3333841-1-angelo.compagnucci@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261220_004432_009234_7AD9B300 
X-CRM114-Status: UNSURE (   9.70  )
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

Signed-off-by: Angelo Compagnucci <angelo.compagnucci@gmail.com>
---
Changes v1 -> v2:
- new patch [Marc Kleine-Budde]

 drivers/net/can/dev/skb.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/can/dev/skb.c b/drivers/net/can/dev/skb.c
index 738d5968dfa68..382ca332b51b1 100644
--- a/drivers/net/can/dev/skb.c
+++ b/drivers/net/can/dev/skb.c
@@ -39,6 +39,7 @@ void can_flush_echo_skb(struct net_device *dev)
 		}
 	}
 }
+EXPORT_SYMBOL_GPL(can_flush_echo_skb);
 
 /* Put the skb on the stack to be looped backed locally lateron
  *
-- 
2.53.0


