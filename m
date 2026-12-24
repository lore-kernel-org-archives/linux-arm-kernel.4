Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83A4A606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 15:35:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=juSJENVF;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j7e8JwD4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=VHjUG8vePaWhaLYIzeWJeaH9kHwQcjMURX/L0gU2WZQ=; b=juSJENVFpxncSJ
	q4jSS4fttPaeVt7Rg4rysrJXgoOASS0UW1fCUx9E+aO7RRYm1GIZ9JH46OZCvHCr/r8Qx5MVrGdIm
	qE8JANKQGuaSaIewAuoXG4kgnuGqv83CVFcHJ6o6bIK+RMuJeAOvIJbGXAJJ54/xItNK0iB1V8pbX
	FGjqhA5X+nUNX50to0XwBG4Oy+8OGWeT3WrLfbkMeCShberH/XjaYW6ktFx5N3WNsrwBeRCFEsmeQ
	x9ULqp3ni3LqP4bRy6vwaaGNG3aqfvf9gh4lqJtSMVsop9otJh0TAqY6I54M/8PvBo/e3Jp8O4nA0
	HC0bHvzPe2bol2ytIyqg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgkqL-0000000FMTO-1x0T;
	Thu, 24 Dec 2026 15:35:01 +0000
Received: from mail-wr1-x436.google.com ([2a00:1450:4864:20::436])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgkq4-0000000FMNk-14w6
	for linux-arm-kernel@lists.infradead.org;
	Thu, 24 Dec 2026 15:34:45 +0000
Received: by mail-wr1-x436.google.com with SMTP id ffacd0b85a97d-4f13ac1b76bso1248206f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Thu, 24 Dec 2026 07:34:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798126482; x=1798731282; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VHjUG8vePaWhaLYIzeWJeaH9kHwQcjMURX/L0gU2WZQ=;
        b=j7e8JwD4PBFZit0d2LjqWmJoi3Gh2zIHDIL8HgE+n/3p3vO0N4D4WV3H35vuRMKyj6
         8wiJYpw1gAwB19x9W2RroSqckntM+gBR9t+IjpKibpTobVxcjLKuG7AVnXczOpMHsdCp
         /GOcI8HIkcPIFpUDnRorUDDLDDUbA0QiFltdb/t3rcrjZjLujSjIXPAluCvMkkxtWYwH
         umMRNX8hjGTwmgDnWCUXxD6yWVDegLgRthdMP538zy5yZb0z+uiqN+/vylqndzGeVQuR
         jjIogBAW9ZgGw71f9dHYQkBLpYf2sc6M97x1aCtsu2RdWoAte3J6053C4Yxy3pIDlP1a
         hx5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798126482; x=1798731282;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VHjUG8vePaWhaLYIzeWJeaH9kHwQcjMURX/L0gU2WZQ=;
        b=KAStCZ2cshdz66ByrtOv0OZjQKluOc8fqO+9xtnHNE999mUhyHOV5gD1BLukviTBAj
         P5nDaJOgugGCmeBsxJsLfUaD+xiSDEsWcETWE2+9aMPgBCw7/LUY9kGhDeWJE7omZect
         D7xNn+x9S+zElusicqgUYD4PhBVbwZhd3EoM5M51j0ZBVj0RmQ4cRsL8Fk6AIvs4YXOf
         ZLY8GlXVio19zpD6dkxx2NdCgDQ44nNL1swa8RvMLIqagZz/5iPysV6ZDCCl1rRlLCOC
         jlSBxNsWJTvdabbZzXZI13cmhV0D8sU4Q8e9f3hFA6yYJfJZEZhl+YzfGaT4FgVzcNoy
         +MZw==
X-Forwarded-Encrypted: i=1; AL+hErHFM+2a3ALWuYdwFGaVZSJbKYurDZ4HaTmnqbbjym9vJaeQ+XQn/GTes8V82U1glctkqW1VuX96x84a1/r8tpy+@lists.infradead.org
X-Gm-Message-State: AB4q+uGt2aQdt+FAJak+5pEJa8+B7ey/Oh9JBzMJfT9VOxRzwKlYgQZq
	DGA5OO5It5F90RxhQ5XndQpQh0j9TWgqiYjhbY7F4e8v8YVjqq+MgKS+
X-Gm-Gg: AZFdTZd8Wxd8b1JbVCaGCxj5bmszhI2Yevg4es4l5CayE80/eS/oAmV75CXC36u6iqh
	w5OW5fN8Oar5DQ0JIz3k7lDR/nP13jRy6Icsd34D3LHDwXl10x+4EQqtOtzm6Gceme3wEfEf2Mo
	Vgl649V7eKrdZJqQhmi/pldi9PMYVQRhIMA9WUWusn1WVTeRdJiBRzi8h3b0Pt42yRr7xNpMXM5
	Ah3MXp6eifJ/d/MCLagnpuH3xH1xOoNYz+YJYuaZ+/ZjxfAc4XG5z/qZk5qTGeqcfm+yiL08u6q
	Aremxfdn5X9uAJfohIzo6aNHMDaQOuWSccRCNk3i2qXDdM7AsOKAcATjOfh6UuH0+VbOn5wwYIW
	4M/uEWf0fPjIlmoEYGog/bZXTrOgpkHEITKbVO3VKV5laN4wVFkxhAemSFsefisEK/mTdZuGIWQ
	pQfn6pt1bv556BvU8Gq3OLc9tNb6OJmaNd98mg2Odr+XdR3GofkaTkwFZybcjFwg3qCoeQaPZw8
	l3CMfJqDfgrR97dCi2y9FGxcveSXXa27dS/ul7Ta10CLFWJdEs38YPMTcFxYe+UniARlUxIx3jz
	o7KMxOrPTnQR8TYhquqENzeOFjq2ldE44daS8WHGhXh35s9ZPmvpaWTrU7IIY1a8TxIdkbn55JE
	yEw==
X-Received: by 2002:a5d:5f46:0:b0:4ef:9d48:116b with SMTP id ffacd0b85a97d-4f00dbfa426mr16841225f8f.51.1798126482320;
        Thu, 24 Dec 2026 07:34:42 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efc12e8f12sm29877944f8f.37.2026.12.24.07.34.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 07:34:41 -0800 (PST)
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
Subject: Re: [PATCH v5 2/2] i2c: imx: return -ENXIO at once when a DMA write is not acknowledged
Date: Thu, 24 Dec 2026 16:34:37 +0100
Message-ID: <20261224153438.320788-2-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <sashiko-outbox-271258@kernel.org>
References: <20261215182952.2883404-1-mehmet.fide@gmail.com> <20261215182952.2883404-3-mehmet.fide@gmail.com> <sashiko-outbox-271258@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_073444_431182_A2BD5639 
X-CRM114-Status: UNSURE (   7.09  )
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

> Does returning -ENXIO directly from the polling loop leave the NACK interrupt
> (I2SR_IIF) pending while entering i2c_imx_stop()?

Yes. In v6 i2c_imx_stop() clears it under the handler's lock, in the same
step as I2CR_MSTA.

> Can this read of i2c_imx->i2csr race with i2c_imx_master_isr()?

v6 reads it under the lock.

Mehmet

