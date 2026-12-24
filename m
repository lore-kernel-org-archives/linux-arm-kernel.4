Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C40E1606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 15:35:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BCpLeEAk;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xB4dg22L
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=EOcDGvayWE/Yhf937mX5VLQzh6fkSA2BOzE6m5di5v8=; b=BCpLeEAk6/hsMz
	mPRdDzut3UChfZVnMv5NjSYWR5w1dxK0wj6gOi2ZRerJugOVw8998PnHt0joaHFJeAG7sStwr/jQ9
	wDts5XTbHgYlB8I3kbydoLbnOZfHMPxgJBi7YOMBgzUKSMfqavVdGsflYGNyEEFnf8eGhhXE2F6Le
	KxbbZg2YBVeh0kModZgqNu6I7pAkLJ+qFT8tv+/mmy7tYO86ZzkrdncBB+L80802PjnAxvNg9oxKW
	IObA9CcFg75olUBOncP0TWD3xoG66MJCM1h8fDAyQBZyltlufKO/zd8AbOv1GkWInCo7TBXzYw4P0
	qlez8zVRXkCKCy4wNw9g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgkqL-0000000FMTa-2QIf;
	Thu, 24 Dec 2026 15:35:01 +0000
Received: from mail-wr1-x432.google.com ([2a00:1450:4864:20::432])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgkq5-0000000FMOB-1TWm
	for linux-arm-kernel@lists.infradead.org;
	Thu, 24 Dec 2026 15:34:46 +0000
Received: by mail-wr1-x432.google.com with SMTP id ffacd0b85a97d-4f10ba7c9beso2081592f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 24 Dec 2026 07:34:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798126483; x=1798731283; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EOcDGvayWE/Yhf937mX5VLQzh6fkSA2BOzE6m5di5v8=;
        b=xB4dg22LgOs5uvx2Sh1Gn7RaHzoGW3mU3MYJIjVwpx9SGAGetiVp10AMyIJdrzmXmg
         E3OrTtehQzeazTzTshLIJ4O8xfTHlJ3n2PXMW5nmfMbwL1e7hJHp1D7pS0l9LQoDLxdr
         iFFg90KP7lh9CtH5C9IH1EdxdrvPfskirHG/FpBCz2Fu//C9lGYwAxlI2f75Ljh1phe7
         IObXMzWrSWm3XJDhgYJoctnZHdynCtypnX2tDDUGlGQcPnr+DKyaRL1CRoUX0v/Vjfri
         nWBN9FDktFQRpOoJ9uIMmrLKzTz7q9Kowq5JI3N3ps9AymgaaaLA/ZMy9/LbRPN9jqKG
         g1Xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798126483; x=1798731283;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EOcDGvayWE/Yhf937mX5VLQzh6fkSA2BOzE6m5di5v8=;
        b=PONjUtx2q2PdEvadVBpuAUYRlpJC3t3t7QPIFC8obEMWDxYzN7IpS9XduqQv9zpXU9
         OEzhj3eUSDnWImJQSXnUK02z3j2aOsd53N8uH5N0YDKHS2ckKl4c/4Kdsx3Y65y3xGoI
         ZD+1REQLQDh/JG2A6akEY9VSdQBBt45VnvWm2uEoUTbyueeketrSxSwpD8WQya5nRBLy
         5ueSkTz4lEnwhtgNJVDGeQLqCr548eQyFg6yR2ev9dXAMlC0iMgwxBE0sPvPCii6+8kb
         GX1C/1yNKDtDAuzL6XuD4V5WaaAFSnODEs9th4QpVuYr+g2BD75OYxlrgFGK3QgxNwEF
         TxOQ==
X-Forwarded-Encrypted: i=1; AL+hErFLFqMZ6puSNOTUgAzPBs4GQEebp9T1Ds6mMR/wpzyGEcG3iNySQ/CqiSxoW8vjUNbsKyXOA6eHhUYoXH9X5cM6@lists.infradead.org
X-Gm-Message-State: AB4q+uGVGvJjhhuWj2C1H1Gx9xfrLjRY0w5Ntcb/MMNp1LOQw/rbrk8H
	U1I7sIRlro6WECzuprcp7v+2Yr980+svjxzoIVToEAKPv0iwKUNIRp/a
X-Gm-Gg: AZFdTZcmpgPxt2ntQ3E6n63gbbeFc/w7sjMubHO9aBF7PYDxmxMjYgpevCvFgUZTzWA
	mYA3pyY5n2YJssCbAf2tUe77BTknaTprcLirzg185mJzPZOubWMygef8illGjVgM5E8I0C9mHFl
	SdFhLtp39IUapR0AwKD77G/ALjCCxbGxy0vPyXCF7E6bT2BdqDIxo6YR7IGYHKkHBGEjl+ubdpk
	AXsRlwXs4KaDRLivcLLrPn2ZZNB/Wx4AWydpo+WtzmIaxMBUAKi2Zg5ODtYAzO9lhCz5nUE3CBF
	qWMOjCiOhEOxbTWfq8vYBPdAn7stycZ4diLlNJl31A53prJ9+6/8jGQI8kEWoegJh+5GudoZBSp
	yVUEt3ArEW4sbcSgBHd1yEL69OKb9DbIA32EH7+z1P2k/m2Gqghl7b2uRwg/U7NiF2/eD+gI3hP
	pAqlHD4CeizO8FB6U7sw71LXqeGktv9RLBW5/b3mJYDHpzaPkFVPT4cZqCs7+CAsYsM8okhhpvh
	bS6IqHs5pwNAgEcplcrM5+/dnLYKVpLJRFFPmBy4tsKAPLzMxOjxvKKm762oHQijm5dUOO8tK34
	cWQ5gDbuqIydG5h08rXx+3AONzf4S9RolVsaPMpAxqfqIuuXPtnGah2B
X-Received: by 2002:a5d:588d:0:b0:4ef:d915:b534 with SMTP id ffacd0b85a97d-4f00deeef8cmr17334067f8f.34.1798126483314;
        Thu, 24 Dec 2026 07:34:43 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efc12e8f12sm29877944f8f.37.2026.12.24.07.34.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 07:34:42 -0800 (PST)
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
Subject: Re: [PATCH v5 0/2] i2c: imx: fixes for a DMA write that is not acknowledged
Date: Thu, 24 Dec 2026 16:34:38 +0100
Message-ID: <20261224153438.320788-3-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <aysH9KUSoq7pmCxs@zenone.zhora.eu>
References: <20261215182952.2883404-1-mehmet.fide@gmail.com> <aysH9KUSoq7pmCxs@zenone.zhora.eu>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_073445_395574_1CF16161 
X-CRM114-Status: UNSURE (   7.60  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.1 (-)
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
X-Spam-Status: No, score=-5.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Andi,

> Sashiko's review's still make some sense to me, can you please
> check them out or at least reply back?

They are right. I replied to both, v6 follows.

Mehmet

