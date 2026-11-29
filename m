Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63ABF606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 29 Nov 2026 04:21:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xdH2UJZv;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=NGkVCwwn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Date:Subject:Cc:To:From:Message-ID:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=g/5yirkMGtzZ8sUyONA2TV7Y7zeKX8fvM9FbmT72HSw=; b=xdH2UJZvZfkz62
	+QfhbsGskRJ8b27h9efiOlGx1SLAe+NDlQGtB+9mk7UxJSI7D67f1MoqlrlwSvYWD0mWhp6ea74pg
	KCHoTvG2jpmvtLVYWX/1jt1YALdMoYqMPJKElfsbf36z5U6jM32n4+9NN1Up3OPvZrFiiiXOrrVpQ
	y1g/X9NEwFaGDXc09jSBaBB0ijmiJc56Q7RcmsL3o+xaqBQ4x6MXVkCGlb30Un9OR0sr/jxCB+ndv
	yOiprpf0SdJ9dQxTk/L/dF+ISOHMCvDktmiSlllluWzTYUVL7W9ChkEjpvfRU0RfgYe5/4n4OYqPy
	NXZAzHZwVbPVDKPkHE6g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXWPX-00000001ZME-15Xd;
	Sun, 29 Nov 2026 04:21:11 +0000
Received: from out203-205-221-190.mail.qq.com ([203.205.221.190])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXWPR-00000001ZLn-10UU
	for linux-arm-kernel@lists.infradead.org;
	Sun, 29 Nov 2026 04:21:09 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1795926062; bh=g/5yirkMGtzZ8sUyONA2TV7Y7zeKX8fvM9FbmT72HSw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NGkVCwwnBE/Y1ua4cvqSCDSNmm+qlNv09uGBIhQYOcLW8MRksh4dUfCpO1EULwVmE
	 tbcc3XwcfA0AoL41oJxdAnZ1t21CFOnEqt1M6TtYq0SKnVQwX64fvvagwW86466WN8
	 T8pJ2DSijGWFRWn+W66OJYD1fcwHslc7SSQ7cxBQ=
Received: from LAPTOP-A8STVENV ([117.147.100.214])
	by newxmesmtplogicsvrsza73-0.qq.com (NewEsmtp) with SMTP
	id 5400EC6A; Sun, 29 Nov 2026 12:21:00 +0800
X-QQ-mid: xmsmtpt1795926060tluaz9zmq
Message-ID: <tencent_3C9647B9B4CB2E8A8B6258BDF61641D26305@qq.com>
X-QQ-XMAILINFO: M+DG/l9YxNXYZi0aPifxdqGbu0hI22awtGLJ49Tn9VlnQ+0iWbHRGTFXfrGLPo
	 CIziV1LkPCrLkik1NFR1Xapb8h3yDCdt0OxuXDvvM6/+4Law8bOQT9f/xo0kVG5ExPs443jdycpT
	 iyNPIG/QBpxIuvUANAdG5l9PAJwjGgIxSW6Q7EoJLeQkn6zBSfJ18/YYI+RHSgtO99Jvq3+yDEV/
	 0NK0y8MZxzfKnedWMwrV4hqVoc7rS8H2MabPz6MvTdY6jKoFB1ZyU4xRUvoxyaxfzmsTB5NYTpG5
	 +sQ0q3ybewWnbrjY5d8D4Jsj2kkmne3OKZOiYxzBUvn35WC/dv/ka91IfNrHVclrXTvJqUkzzwwg
	 z1dFZKWE5mPVe3M3xOuBwFioUVgdAzS3UI7/z1eLkhhj0O1YZEVLcD+cd+qGldIPv3kbKGL0zcKx
	 1YvoxBsUQja1LiFkmaKh58GuNvf/BJ6aqmekc3GvQickYEcXYD5HYT7RJktj2Yb/VyzLMPWGqBMD
	 nIgBjnc4uBEmb9aJu6fAdXXsXKYwxYV1K/rPBSeqxSIHiFctpCIJA0iS7e6lMEZ8iIYHac5LB+G6
	 j+zaf4p1jd1BQE2Y7g3eanCefUDbZRxybQADgmLK4l3KFoY+C9xy78P39/BVe/hBKdGv8RVU+B6U
	 lruq5bp3D9ANJpMH1hon8q37NSFw7k0RPL+az1Qa1Di9xMQmSTDXxEdK0nn/nIqq9k6nWdttE7Xj
	 BNLRDqkLnvVJmiqG4KZAmx2otkSWf2r+HO1L6PlWFCaxVbvomFsYkFFB9Vl35CzoXpuxv0LfYmaC
	 aGue5UO893AhnIkLX2jazR62OJk7kRfxe0sKS5aYIQ1/vddytbJIfXzATUg0jSuSMQgY12NZ9xaV
	 Qb6gB/rE1BFfDhoM6TKu1qEksycXL9GoVZUBosZbtQQTLm1GxcZbjQ/xljvrkbhocz3Vu2NWscsY
	 iuPxUstkmCZG+O4Z7oYtxSwbO2bwKY+qKy4JNb22qnS2Ub/ZKdOLpeZNV8lnEJNfPhRx3Hd1hz7l
	 xeTn53Kg==
X-QQ-XMRINFO: NyFYKkN4Ny6FuXrnB5Ye7Aabb3ujjtK+gg==
From: Yuwei Chen <2522445001@qq.com>
To: netdev@vger.kernel.org
Cc: MD Danish Anwar <danishanwar@ti.com>,
	Roger Quadros <rogerq@kernel.org>,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH net] net: ti: icssg-prueth: fix device node leak in prueth_netdev_init()
Date: Sun, 29 Nov 2026 12:20:59 +0800
X-OQ-MSGID: <20261129042059.759-1-2522445001@qq.com>
X-Mailer: git-send-email 2.53.0.windows.2
In-Reply-To: <179588543188.3294.18422662871369870293@kernel.org>
References: <179588543188.3294.18422662871369870293@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_202105_622510_C2D0BEF2 
X-CRM114-Status: UNSURE (   5.71  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The missing of_node_put() was discovered by a static analysis scan
and then confirmed by reading the driver source. It was not triggered
at runtime, and there is no stack trace or kernel message.

The change was not tested on real hardware.

Thanks,
Yuwei Chen


