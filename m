Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F6D3606A322
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 07:37:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3NXIhz/6;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yKg3LW7v
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=oFXxznXycnf0fI4pTgAHIDYxVbZkqC/tdz7qUeGTIv8=; b=3NXIhz/6zDRg25
	EySMsz65auqakDTTWP+6Ue8wQcyDSWPlbAO1h9c3Pzto91gGBtx8ZiIDjq7o2EYlctSp2U1Tqju5T
	3kS6NjbiqPLc6ww+8Y1dreyKEeL3pKyorDflz6O65Td4UNB7CqLMypt/0B4XJm9N4PD1l3wPzn3ro
	XjNGvJ3q+fnUx5J9KSjGZW7HfMxep//j3Bd9uXfEQVrscKv+qWRFNxixvSFBvJNmx8FPB7a7dJ/Cq
	AlXF/3h4a4jXSPGjtcv/MZ7+iFLnuozZYFzFPqTJLh100WhLtPkhlO65i3ygK2JvYs3fTG3n4s3hd
	IuAVqyXLzwEAokb3ucJg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ1N7-0000000DlNy-25tm;
	Thu, 03 Dec 2026 07:36:53 +0000
Received: from mail-wr1-x434.google.com ([2a00:1450:4864:20::434])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ1N4-0000000DlNV-3uu4
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 07:36:52 +0000
Received: by mail-wr1-x434.google.com with SMTP id ffacd0b85a97d-4c84abcb549so2873199f8f.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 23:36:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796283409; x=1796888209; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oFXxznXycnf0fI4pTgAHIDYxVbZkqC/tdz7qUeGTIv8=;
        b=yKg3LW7vTYlc0vn5YSGP7B8NJvQxbPlwC8WQ3lmy0W1gYpbmZ3DYwVPjZ/IETLbV9l
         L5STZTs/Xh/MfvOqS2zDaZZYrDUPCOOnJulwF+2+aMbY2KNBauUhrBVHj+YXdzjVZUq1
         YX9SPX4sUbOMtUJONGZplLHiMa/rZGwkmtq/0m+ITCdil49t29AYOD8nsoPJHkBnf5F2
         VxJpndQHa2LLjGLHJl2p6DM4CvVyyr80D9pjTDIfdff6hyhdjfTv0qj0y6qZ6leI36Ot
         hnHepZR3g869KQbveRLDCvaNLRgL+qNsO8nBedQaVQx5TmwiEkWFpoBfHlhW60Bw0roc
         0Wpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796283409; x=1796888209;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oFXxznXycnf0fI4pTgAHIDYxVbZkqC/tdz7qUeGTIv8=;
        b=FzSsXocZ6hBVNhynd7Kb0fz3ONS1r2uB9lMRB9bw/EaB59FPBgbR1aFog1dNJdd8X4
         K8FrypTQBRmhs1s5auQfuLB5HRChYZpxMCwWLAFlUJ2CKXk0PuHsremvjvdFsZhGw5Yw
         16OhUhr4evQzfeuQnLn2ySafyjdBz3iEg4yr8J7lrpsFoHsnEhaWdmIFOJBsbbGXFfCQ
         H9UdjLeCwKr7Vfr0swfOfVA1Hd4RM/mwmnwt0TmqXd9kuj3nNXY+pk0yvbNyBdaILcjx
         6HdcxhE737qyDzKGtfRMdwsQSZ4ncEMJIbsrhL3OBTrFMX9/WEha7I42+//Z8zCXunFJ
         WVDg==
X-Forwarded-Encrypted: i=1; AL+hErEIxfzRyt09tiQmf0aBx3NYJipx++LVictriTCJ71SNvzjJUZPhYlfz7mWuFHB5nNn/tDK1Rd8mL5pGW89VIrCb@lists.infradead.org
X-Gm-Message-State: APuU4Z+v+qszISNGd3h8hZUZ+bVTXOG9ucrQ3GKd92XO8k6g6uAVaQ99
	s7z7qHrhPLtSyqSXS7YcUeAprLZnALxHdCBRtUsCyVw5da3CQO3pWkNq
X-Gm-Gg: AZFdTZc8KiHCA5iKP0F6JPz6CqAUMpCgWQ68bN9adbio9+el11CnbM1DgG9jxI0LNr7
	doVP7ZS4F0J6jyYfMycAPLbPv/9fTTGqvsGQF0N1OGJyq0z6qrHitMEQYdWZngDXNbJnD8G/7w2
	gpWv9WblroVbPbVXpMAuFgeIFZVZFZB049iYbpaSVwnUjeGRWz2KJNe+0PSwan+cnxCIK4YXfIX
	P/RyGwd4KJKnInp+Nf3FpbktnoDXuu00VSJvJ3bV+e63qZzOkHG58cajeR38C8wmUKCM1Ct7IKA
	ioUoQ6kpllVPaVS18Smktd3EJdhkRclGBxeaJfnYtOEa4mMQjK7iv6rfsicV1MwOKRlZk6syVVo
	ItROfmogWh5mVtucg82jG+y1oupp3ipni0mC5f4c3mbyhJaqTUnmp+xcwPWIgep9pUtTOT0Lr7E
	mSN3q4F5n4ThcLJMrngfge3HSguRoIMnzHbX0Z//Pj+/Xi2pfTP/fODagD3BCLgENoFtp/NojWo
	mlqPKOFvbkPbv3vnTKTgHr3+Nq6hsbU5F5E2DBzpnELf5fQdng4U80guSEzmwm+rR9t6NcL4uyX
	Ygn6LWgpbbgMnDBS0yTDQqDzApbGgzcBhRXQm7AntW6TeXMTLAO664/TbPwvXIVyslR9KPWsmF5
	uY4UecG57dmgIcJglqbofMlIvkMvCmw==
X-Received: by 2002:a5d:6f07:0:b0:48f:fcac:a5e2 with SMTP id ffacd0b85a97d-4abb47b243dmr78359489f8f.38.1796283408695;
        Wed, 02 Dec 2026 23:36:48 -0800 (PST)
Received: from romain-ThinkPad-P14s-Gen-5-AMD.home ([2a01:cb11:543:b100:337d:192a:5086:8974])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b205443sm87716493f8f.39.2026.12.02.23.36.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 23:36:48 -0800 (PST)
From: Romain TISSERAND <romain.tisserand@gmail.com>
To: David Laight <david.laight.linux@gmail.com>
Cc: Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Maxime Ripard <mripard@kernel.org>,
	Frank Oltmanns <frank@oltmanns.dev>,
	linux-clk@vger.kernel.org,
	linux-sunxi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] clk: sunxi-ng: nkm: use div64_ul() for the rate divisions
Date: Thu,  3 Dec 2026 08:36:45 +0100
Message-ID: <20261203073646.3099665-1-romain.tisserand@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202224025.07df2dd1@pumpkin>
References: <20261118162237.1664352-1-romain.tisserand@gmail.com> <20261202224025.07df2dd1@pumpkin>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_233651_412885_713FFF99 
X-CRM114-Status: GOOD (  13.09  )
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
X-Spam-Status: No, score=-4.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FORGED_GMAIL_RCVD,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi David,

On Wed, 2 Dec 2026 22:40:25 +0000, David Laight wrote:
> Exactly when does the truncation happen?
> That is what actual values cause a truncation?

None. Every NKM clock in sunxi-ng has N <= 32, K <= 4 and M <= 16, so
n * k <= 128 and m <= 16: the divisor always fits in 32 bits and
do_div() gives the exact result today.

> And if there is one, why does it only happen on 64bit.

Only in the sense that the divisor is an unsigned long: on 64-bit it is
64 bits wide and do_div() takes a u32, so the conversion could in
theory drop high bits; on 32-bit unsigned long is already 32 bits, so
there is nothing to drop. With the real factor ranges it never happens
on either.

So "on 64-bit it would be truncated" overstates it, sorry for the
misleading wording and for the Fixes: tag: there is no bug to fix. The
patch only quiets the coccinelle do_div() check the robot reported,
with no functional change. If the maintainers want it, I will send a v2
whose commit message says just that, without the Fixes: tag; otherwise
it can simply be dropped.

Thanks,
Romain

