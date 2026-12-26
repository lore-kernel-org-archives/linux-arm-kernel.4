Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38EE5606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 26 Dec 2026 18:59:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=H7ftuxwM;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YOf+kCu0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=KPyTBTx0/OJRNWvVcTzyDGAp4GpAjz83fchwkRVIwXc=; b=H7ftuxwMvBQ/OT
	6ybe4/dMAtbE2w+oWIAqMIz5gALVFZfktMbJ5Vi+wMOT7dWCT26N0es9gDGJvy/I4Xk1F4l+re2Pc
	4qGJ8+FECl/OVjPeKSI4Tt0mY3wnTJ9LysDDuKfu+PR1MZBRFlHUAN7gZjNU2Q3IPkcwuwYowyV38
	URlfoyl+Bv+hILMqx6PemlhQCniYG+T6mvyfLf9b5COgNbwoDi4FtT0KzSJDjqE95fnfrw3t4dezv
	h69tpS6iQ4Rt+Wwq1s/1iiaj0O/p9CqEyb2fTDe9RVGqpce+2NltmxbEDsPGLWPW8u/Wx6Hw9ZjPa
	qQg4OdG+e6Ga/BPfv/1Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhWyt-000000006Rv-0jzM;
	Sat, 26 Dec 2026 18:59:03 +0000
Received: from mail-wr1-x42f.google.com ([2a00:1450:4864:20::42f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhWyq-000000006R1-1MTI
	for linux-arm-kernel@lists.infradead.org;
	Sat, 26 Dec 2026 18:59:01 +0000
Received: by mail-wr1-x42f.google.com with SMTP id ffacd0b85a97d-4eff3b8cf92so2348214f8f.0
        for <linux-arm-kernel@lists.infradead.org>; Sat, 26 Dec 2026 10:58:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798311538; x=1798916338; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KPyTBTx0/OJRNWvVcTzyDGAp4GpAjz83fchwkRVIwXc=;
        b=YOf+kCu0o3R73I5NLzNGuixKS0ihDPYKim/9/yOIO6mDFlE7+6EAKrwiXpHnRKwukl
         2HNjXl0SccXJwz8V9b1TI1A0ud5RXa4VlwAsWki8o+pMUL6H7pwaVPJI2O0fqq28Sw5Y
         En8pu0x6oHHFbkJ1KLOMv2gSeNLhyWMiixyF/M0a1+8ATQ3EqBCVT3kUef3VLQCOy0w/
         JO89pomDG3xxshCY/RGRPH/6o0ex4QOlkAOYnJfvQy2i3ec1DQ8ds5weBe0X+cCkZbJp
         90/vuPh2O4kn6DY31+Mhu5DtX3EDCTgz2ECpUkLciOZkUFIKA5ZBsxjdBPiImHF0Ixsl
         12dA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798311538; x=1798916338;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KPyTBTx0/OJRNWvVcTzyDGAp4GpAjz83fchwkRVIwXc=;
        b=tvzO5sdlrM8rPP52B9Yhzl27Mp7sJWT9wxW76O02+8BC1RmuoWBJpp7v5kdqygggbl
         +5Ow6BP4qJA7iGzHfw0HXBG4TP3VpBhnjG6gdQADYCimJluK1wXaf3C/Oo+MaRMmjSk4
         CYGl1zzlmCPlKgswuqMPGsHxiBJ4IpSHM/v6dbrYlVjGuwXBICoicKfgHQ20WhXol41P
         HJVp4Rv+xjYAic6hJPrF0EFS4PFGB5zQ8VX1R+Z02kmdRmnRW8/A3VbFBlMvCFHn81mS
         fOT+nzb6K56cceB+HKZxdi/TWh5NKBSxxVaRo56ssNyLBozltmo5k32XffhailGSFb7h
         +1Rg==
X-Forwarded-Encrypted: i=1; AL+hErGuILqUCxpsbwNrxmo8+cBCddXmIfjFYIyCRHEfcG5XhDeSpDEHR0N1wqm3iTi0ySC09GyRmzEnzQbu7oocCvsg@lists.infradead.org
X-Gm-Message-State: AB4q+uHP1DgyCvI6REzbPqt+fSo4CtOuTBSOOHib/GUYHqIJ1H6ITlWe
	sHeeIJD3Ja+2zHjz5kv3cv8GzIWORnEBvm1+dFjhsEmPtJLltR7bkiVA
X-Gm-Gg: AZFdTZeErG2elijqV1K35X+4igTDMesb0LKKeoqagXUBJNvmcATIt7mqP0Yce/IVWXm
	5/JFlGI73pJiXF8HgWJ0zmJ+wiusItu/EVsJ4uUX24h6QwAYvI0qhC2SGBDX6fihydypEi21Tgi
	YJWhUuBN5+JY46dqTWAYieHB+28Ia7kRvhOW3SZNg5mAhNGhnub5U6NbQjuOM6MOg29sXnqJ16/
	V4fWM8ah9QYKl4iMSG4ntTca6c4yfr6H/uTgpsXQMfcRQsKajQCNbcSqU0jYmVfKkFs6orvXlJk
	c4hxDT0azxCjRqJ80dfSyfn5cIchuyNyxqafUlXPtmKpxL9bHV0k627BUImBA4ctKvTmW1De+ij
	RDETkOeDGI2bG+2IvvKCniNFIqo8lsHkFkntg40830DQH1t4r4HtqHDdqYcswYGLiTrflpRzN6J
	3q5rgvt9Q0YWZuuVacYSxMF8Yw7DDZoZgQsAQ84C583kSJvpH6Hr3dciNDz5+De7LzHxRKb9Ly5
	JmAOJwvXumnkVbC2HJRJW35aSlIL6UdIuuD6G7KVUjuEqxoTAXLMlCoC8x2Jw93BVI07C9y5M7u
	WUBXEyQQdSTHDav3IISWoiu2JxB+4ZZ+v9jKIlRzNYeesoQ6WrhQve3T
X-Received: by 2002:a05:600c:a086:b0:4bd:c0fe:1d5d with SMTP id 5b1f17b1804b1-4bdcf8b06f4mr258036985e9.20.1798311538271;
        Sat, 26 Dec 2026 10:58:58 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef1efc1999sm52854443f8f.53.2026.12.26.10.58.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 10:58:57 -0800 (PST)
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
Subject: Re: [PATCH v8 2/2] i2c: imx: return -ENXIO at once when a DMA write is not acknowledged
Date: Sat, 26 Dec 2026 19:58:56 +0100
Message-ID: <20261226185856.1602498-1-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <sashiko-outbox-289093@kernel.org>
References: <20261226162231.1483233-1-mehmet.fide@gmail.com> <20261226162231.1483233-3-mehmet.fide@gmail.com> <sashiko-outbox-289093@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_105900_366538_FBEA35C0 
X-CRM114-Status: UNSURE (   6.78  )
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

> Can this check read a stale dma->dma_transfer_dir from an earlier DMA
> write during a DMA read?

Yes, between the dummy read and the assignment in i2c_imx_dma_read(). v9
tests I2CR_MTX instead.

Mehmet

