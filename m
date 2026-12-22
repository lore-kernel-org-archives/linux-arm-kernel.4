Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 692A1606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 13:57:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jYUQZqbT;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rQcj9N5K
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=3CejPooNm+IvWSFEsIQphw0suysTyxh3ikJh83YcSMs=; b=jYUQZqbTkNYNYmGyMbL0Ou1+D9
	yyXYMrSRmQsUesG7dXaia5L6qbCTBHbyN6+6hli77rqQZzOrSF+d2y3VP7cX44S74omY7biMxzp6k
	TIzKV4oVsXY+OjbgcfuUQeuLjIVNc+hnVh0dN/yMIU19LdLkhZIDlfEGJ4/I4fpWu41s8Vs6Cc5Ao
	1gx0F8HPK+wGdUTtCbgECul2pKMw+UyaOr4FvPzsVK2dFpoi9bFA9s2ZQK5+UgwpDnFH1DMHhzPrS
	pVWjv5AHu4pE/Z7mTLWOpTUuzIj89E3whPHGXxNt5MDTzi/a7MpmvJDcTAEtV3UHy85t7R08TaqpC
	SUMNasbw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg0MX-0000000ApMw-07gQ;
	Tue, 22 Dec 2026 13:57:09 +0000
Received: from mail-wr1-x433.google.com ([2a00:1450:4864:20::433])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg0MU-0000000ApMY-3fQw
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 13:57:08 +0000
Received: by mail-wr1-x433.google.com with SMTP id ffacd0b85a97d-4efee1d20d1so424152f8f.2
        for <linux-arm-kernel@lists.infradead.org>; Tue, 22 Dec 2026 05:57:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797947825; x=1798552625; darn=lists.infradead.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3CejPooNm+IvWSFEsIQphw0suysTyxh3ikJh83YcSMs=;
        b=rQcj9N5KTlLEYlHI1buhB5HtGVcnRUzI/RoNQTNhP+Ig544zncP94zPw0V22hmhjZr
         pmxjoT8Vc2pJaHWclR8B7lT/5SXjhQnzhmeTx/9kYYMG4bQ+AifFu4M90wIgYELwefDv
         HvOqgGQXE7p6fX35tObJeo/lGMIGqd5TCk6jiPUU0U18iSZtGG5XmuOdeu1MfMcqNf5h
         AHyfJNFZBorX/wFxi51WjrzrI6TCRHvE78hgU+7sMMNYRwFu7YuZaQhqNZUEM8h3L03i
         bb3+AV6fErE72cOYzqftektnmqvU29acJxSHyw0hJ23pAYjPdDT80+rb5s9nC+I7SB0w
         /gGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797947825; x=1798552625;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=3CejPooNm+IvWSFEsIQphw0suysTyxh3ikJh83YcSMs=;
        b=Cpw4069/24L5qM781yO+iZHWqrU2LQ/ACtgPQnNpMv+xQLDp07nasd5ygYTezcItTo
         q2TJL3HfW37rGLz0pf9mdPRSOGgRCKa8qHOZOJeiT3KSWDPBAj//V2QrOTxFag6quZmU
         vrI3Vs3x626hrJHrEjT/T+MItC415ZaUpftZPnDyCBmhgd2/OKN0gBRHkXvLEFe/aik6
         5IWZTgrckIGvr1TWNiOAUdHznEoptMd7HdM5tVVQ3P8CjBw7eJ/y688Q5OuQNCZGr7NM
         RdNriTV+akpOCPlUYFbgqS4zClK6mh8cBr2aEK0rGJXlkdrnYztfKnMUja88Kelc4HMJ
         elcA==
X-Forwarded-Encrypted: i=1; AL+hErEhJS7+eB4grkYSc7mWX/u7SIZ9fJQNfGTjnIF0R0eXOtP90n4R7W410mMjQh8kP3QEpw9VantyJRklqUCeUlcg@lists.infradead.org
X-Gm-Message-State: AB4q+uEJSK/1zgepdX+RQ0m0udKLx3+6ZbZez8CZkbm1zaui2WJ0Ea+V
	kjZtxeJHHbgu8XUgLMlF7/jVaUu47TS+ypq0I/fs3dKkNHztgo9hGVD+
X-Gm-Gg: AZFdTZfiWxlcq7nFLmIF7s+kYV4fMlOiP4JQDcStA+hM5WDBZ5wK0HGEvHxMqwg4mnJ
	8ZOCR9KAT2tt9nxH578JMs+bM334MkJ4NebHiVrYlg5NgQqreTEkCYtib1ZCwdCDWynnFQWcCvE
	POWglrCSJnKl5tpdCZ9A0IcuqcUSuqS7Slp4uHLOmMlEGlH13nriI98xSWt5lZchLIQBCyaoRj3
	VLSOZK8HCxfDLN7KgovTh8qvPVJdqrh9mt6qvLqLwFrZBzIgf+mOIyuUu6NjF3cCHekUOWZj6in
	ExlE3jyA/vDV3KsS1PQmMaB++QbGl4JvF2nDcx+htOaNuLjtdo1kylRRMthH/HLJqhDGRtvejCR
	GBZ/xOzc4wy9dq6QTqPxqIeayCa4ULjtVKCb0ehDWe4um09B/7FWc3lS0HisTSCs5nutgABxhY5
	dHEn1FIgZL6lDppzEI7h3QaOVi2i9aZQRbIPapSON0he9WYgZX70FEPB6PAWd85ayNOo2qT4xBR
	0ThKKQADqCc0ywf1VuwJ9XLnIX7fVMLlzF+yShzl9TcMl9MBmi4FBKg03IfrR4IOhn0Ut6UNA77
	iBK0SnIz8ALAeJ6Bs5V9CzZEydei01EaUxAgEscdfo6/vsKiQwtmPRYRA9Zn0pgXSb1Ta6whPi4
	IPflISbeSt2aq3T+lHXtiM1mpJytTyNCXPuixJRWarhlG/6T1+2NjfdBuZ6BU1zvBod5Tm8A2Hb
	f28U8mjntNy18s3Vnl9zMcWFzMPKlX8I0UKw==
X-Received: by 2002:a05:6000:4283:b0:4ef:dfb5:d641 with SMTP id ffacd0b85a97d-4effb79715emr3614933f8f.4.1797947824819;
        Tue, 22 Dec 2026 05:57:04 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f0e76c8086sm3112547f8f.55.2026.12.22.05.57.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 05:57:04 -0800 (PST)
Date: Tue, 22 Dec 2026 16:57:00 +0300
From: Dan Carpenter <error27@gmail.com>
To: Paul Kocialkowski <paulk@sys-base.io>
Cc: Lorenz Barta <lorenz.b.barta@gmail.com>, gregkh@linuxfoundation.org,
	jernej.skrabec@gmail.com, linux-arm-kernel@lists.infradead.org,
	linux-media@vger.kernel.org, linux-staging@lists.linux.dev,
	linux-sunxi@lists.linux.dev, mchehab@kernel.org, mripard@kernel.org,
	samuel@sholland.org, wens@kernel.org
Subject: Re: [PATCH] staging: media: sunxi: cedrus: align arguments with open
 parenthesis
Message-ID: <ayqBrJuBQRDeLm5u@stanley.mountain>
References: <ayp0xSla3hptcnmS@stanley.mountain>
 <20261222132249.54344-1-lorenz.b.barta@gmail.com>
 <ayp7tLLkgjOO_1Ai@collins>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <ayp7tLLkgjOO_1Ai@collins>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_055706_925925_152FDE35 
X-CRM114-Status: GOOD (  17.82  )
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
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 22, 2026 at 02:31:32PM +0100, Paul Kocialkowski wrote:
> Hi,
> 
> Le Tue 22 Dec 26, 14:22, Lorenz Barta a écrit :
> > On Tue, Dec 22, 2026 at 04:01:57PM +0300, Dan Carpenter wrote:
> > > On Tue, Dec 22, 2026 at 01:39:43PM +0100, Lorenz Barta wrote:
> > > > Align multi-line function call arguments with the opening parenthesis in
> > > > cedrus_device_run() to match the Linux kernel coding style. Some lines
> > > > exceed 100 columns due to long V4L2 control macro names.
> > >
> > > So, you're just exchanging one checkpatch warning for another...  The
> > > original was better.
> > 
> > Hi Dan,
> > 
> > Thanks for the review and the explanation. That makes sense — I will
> > drop this patch and avoid trading checkpatch warnings in the future.
> 
> Yes honestly this was done on purpose. The single-tab align is a lot
> more readable than parenthesis align.
> 

Of course kernel policy is aligned, but when you can't do that like
here, then I prefer two tabs.  That way it's aligned by itself instead
of with the surrounding code.  (But obviously I'm not going to get too
terribly bothered about it either way.  Just saying it because you
brought it up).

regards,
dan carpenter

