Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A810606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 02:49:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xwcdLctB;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XPBLLBoG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=gNj3Kq9SCvn0P/ph+fhiAWdw3W8xXt23Wq+xPLN72Yk=; b=xwcdLctB2ZGTkt
	RKz+N5fIFRuBxAxoxD81fqpbEUZmbZ13wD8f5KsqUbkRDQPFUMCRJae3Vo+zmwwOEt0Iut1KOhZWp
	PdKvs/CV+ZV1+jtLvNlAO2GqzMrymD9kfDwUBRg1JgJz3UHYHVivF6oPFM3jCZf7StxhPQKRoXGEw
	YI6UHxaQipi80eeiZcJ1MtVupdrm3GjeZMoUeJVNJQNuIUijF+0leqGyc1fV/3aNvKnWtV97veHIs
	8d/LtoqEE9P33J8b7dxdYCJCIkB0S8U0CRpDY/qCE2B4tu5uf7TlDhcZuJx7reQ7ne5qJZn1P8pxM
	fEGslw9WzbEG1+jF01KA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgCPJ-0000000BzcW-46fX;
	Wed, 23 Dec 2026 02:48:50 +0000
Received: from mail-dl1-x1235.google.com ([2607:f8b0:4864:20::1235])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgCPG-0000000BzcC-49zI
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 02:48:48 +0000
Received: by mail-dl1-x1235.google.com with SMTP id a92af1059eb24-1a2761c69fbso2507564c88.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 18:48:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797994126; x=1798598926; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gNj3Kq9SCvn0P/ph+fhiAWdw3W8xXt23Wq+xPLN72Yk=;
        b=XPBLLBoG7UNQTsCCbkv7wP3RS+3gP4pTSnhLJORF+IoRXrsjnGSsoLNL8223cly8YH
         4zSb8NkDZTYx/We5vU3ukojEboyDUXnCS3NpArg7SaGn7v9Pg3iVfWwqgfikdtaET1sn
         HwjGcU2N1dDgycy6otsg3vYvx8o4jG79lxEuqAP8iyhvwYws5+/tpMe/nmlV/V0Vy0Da
         4U5lEZbT5fOTucAwRpK+ZrEugbyMzqKneniAWWRBJfJwZUr4jJCSfO4toXwpEjOwDaY/
         1i3CG9AYQMGHkzAT3dsERXVOvGVjiM7TVyiDgdSjhHibzXuCt7gGsC9DUizrHo0bNCTN
         cMXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797994126; x=1798598926;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gNj3Kq9SCvn0P/ph+fhiAWdw3W8xXt23Wq+xPLN72Yk=;
        b=KlIHoJo0ZUGWHhgWPjQUpIX+ypIcZWIegtCGsUTx9O6o3uP2wxaDc5cb/cmKQHS36B
         fdL5JJZ4frABYKsszxPovZd/BWwWqP5mxK1kv5y213VhwE7DLJ4hVtjJ7L7aMOC0XQmb
         SWfOWBBb84iZ+iPndRNi8WJ4h55pEPbBqEvSmE3NGOJTRP9T2Xeu14mWDGTzMGPQeJvZ
         vnZPShqm08s3j763LIR7wyWkv7wW9SyGRd/iJSzMxdFBzekfsRl2Oz1IQixV5Kt6mm2h
         4Hzyv1A2ZIn3EGybVRnJQITjmQIrcRGdYF3TzNk6GytK7JYMgL3QpSuBawBw8ssJJ8Vh
         6UvQ==
X-Forwarded-Encrypted: i=1; AL+hErHqhaNxgZ7h9f+deHKVpS4kvERA2yMpNZd4kYxcSDcfYLLHgdLO0pcTiIILb7LDPNDohAnF10ZSzJJdT/fLSLJJ@lists.infradead.org
X-Gm-Message-State: AB4q+uFAzHL9dK3NB69/llDyqLF282iLOykU+wyTZbSg1Os2Z96uEQok
	YET9th/W2WdCX8cxjQs2vY+eoVRpdkmJODzURGbjLaRU4cXCMw077VPv
X-Gm-Gg: AZFdTZetxoh7oSrBfBfYGIOTZXqZUtXanFd7UUx8GXaXkacvRIM5znyqpphJWjIzRjo
	D3+uHnRbKbhaj9jdtQNHxpJr9RvBlfHtxWQD2o/rNCSeC7PlzlFl6H3O3C3jv0laV2W3ftW8Hm3
	22vO6C0o56RWtM02W4vZpkK9ZQj5As/xWkBm3+RZmY/Plu/yZxEkgmdvFhQZGX3eCKwi7kQglvs
	l4uQdFiE6LyUKelX6FR0DH4BpaFyFlFd9w8VUrKebgyhkyi13JVJb2nP4SH/sF45e0j7KfK6Iv2
	J6hBWMiSx44/na5GcP5qxDjvRZ3/ohlkRbBV1t7f/uSl4ofiFT6/SNryqHfktvaXPzFk2H5uLqr
	71x8V3RfGO5q+GkvjreAIJBwDC3c3ytHcy5P7xcDhDpdaQMsfHUpeVhg5fHIEup3hgwzzteL2y3
	nbv4vB/3GNoDdCyuDKwvewPHTRd9IHNr/uQsCPdjb+zng2MZbKNaMBkO/65Q+HcA64/omRhLqBu
	w6xZ6YawbpYiTAAox7g5SCrBWYLfPQedP66dsmJ9sYByqKyOR/EW9jvdunmVJrmiwDv3hf543B1
	qYo2BJFTC4pGOfzQLoR9t1v2a+ityUjUGYD95EV5AllEUCuuArx5rrEOaDfy2lTTzm4UUhqzN8M
	B9Sj+Gfxi9Hrv631lIw0t//6YFG0Gp738G6g=
X-Received: by 2002:a05:7023:c9d6:10b0:1b5:3616:5961 with SMTP id a92af1059eb24-1c9b28bb813mr3922063c88.4.1797994125599;
        Tue, 22 Dec 2026 18:48:45 -0800 (PST)
Received: from hyeonjun-ThinkPad-X13-Gen-1.. ([58.103.2.201])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c158ade5bfsm37364722c88.1.2026.12.22.18.48.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 18:48:45 -0800 (PST)
From: Hyeonjun Hong <hyeonjunhong330@gmail.com>
To: Shirong Zhao <shxzhaosr@163.com>
Cc: Andrzej Pietrasiewicz <andrzejtp2010@gmail.com>,
	Jacek Anaszewski <jacek.anaszewski@gmail.com>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	linux-media@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v4] media: s5p-jpeg: fix zero-sized downscale rectangle
Date: Wed, 23 Dec 2026 11:48:26 +0900
Message-Id: <20261223024826.1395731-1-hyeonjunhong330@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261222120240.18-1-shxzhaosr@163.com>
References: <20261222120240.18-1-shxzhaosr@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_184847_029922_4FE8C66D 
X-CRM114-Status: GOOD (  13.59  )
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Shirong,

Thank you for the update.

On Tue, Dec 22, 2026 at 08:02:40PM +0800, Shirong Zhao wrote:
> ctx->scale_factor is initialized to EXYNOS3250_DEC_SCALE_FACTOR_8_8
> (0x0), so it is 0 after open() and the branch is not taken then.  The
> branch can still be reached after an earlier parsed header has set a
> valid out_q and VIDIOC_S_SELECTION(COMPOSE) has raised scale_factor to 4
> or 8, when a later JPEG header reports a width or height of 0 or 1.

The description matches the code now, and the two zero checks look
correct to me. I have only read the code and have no hardware to test
on.

Reviewed-by: Hyeonjun Hong <hyeonjunhong330@gmail.com>

One small thing I noticed, which is not new and need not hold this
patch back: when out_q.w or out_q.h is 3, the rectangle is 1 pixel, the
ratio becomes 3 and is rounded up to 4, so scale_factor stays above 2.
There is no division by zero in that case.

Best regards,
Hyeonjun

