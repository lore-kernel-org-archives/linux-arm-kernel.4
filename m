Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D832606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 28 Nov 2026 16:02:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=L1iXjfy8;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZT6ajTqQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=NHGpgIfT9gkN8XNOZtZ1BNbjuZbQs+r1ps/kAc1Q9Es=; b=L1iXjfy8oVj5j7K9VRXrgs27hu
	JmIbs8xTP+mlIYE7Wq0ZI4JHujkCwIzDXMgctjm+HA+BHmfUpgA/zvMsmRk7qau+nL3ID9O1gWn+5
	vMoGe5zTxzxzgMqoBxk7FaEPSZJ8F4LO1XVU0wd/0PSJ4bv80TiXana2mxiRm703KdWQpciERLo3R
	QG+5OszWtghSkC0ldnWgS+tckQQ/Ubr3llVSpTJthgxexyBx/Uyo42FcuYM//oCSslM9AWtJUjH0m
	RzzTFn8pAvBg87z3QQEXI0wLJlZxZFQpaVKxZr5W4v3UXFzEVTbRHMwXpXAdQgZ8svk/r+Pandgcn
	VUdeWNFw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXKsP-00000000wB3-3DhQ;
	Sat, 28 Nov 2026 16:02:13 +0000
Received: from mail-pl1-x62b.google.com ([2607:f8b0:4864:20::62b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXKsM-00000000wAd-2m0q
	for linux-arm-kernel@lists.infradead.org;
	Sat, 28 Nov 2026 16:02:11 +0000
Received: by mail-pl1-x62b.google.com with SMTP id d9443c01a7336-2f03920c477so75712805ad.2
        for <linux-arm-kernel@lists.infradead.org>; Sat, 28 Nov 2026 08:02:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795881730; cv=none;
        d=google.com; s=arc-20260327;
        b=Y2f011siC9WOzn9stcQSK+Myq2G0qU5Inf7SpJF7cD0UEKG0+vmca95ZSFM3Q8NOa0
         Nqax6m+JLJR36Sw8Bw6SaWlvSRbqGsE4SV425AEvth5LxZXw7HN/tf9vGE6Tbdst6VKk
         iEJXnH/NiArFPpjB7yIBUo3l1Hd+67y5pEk9nbVGSRTwOPenLaU0MKVAylEG6MQB/Tjx
         BLdMaVHElZS/jQQUDx853+DAbnPsOmPePwOR5skCtnM8PJl/vNv6HpwM/ucfuCl1BqEC
         4ysR9lzYeF0EEo2a2RMfsNsetK47qnr6JzklMyd0tiwjjTM0CO+ESGsMXOU0KSmkBajy
         jLig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=NHGpgIfT9gkN8XNOZtZ1BNbjuZbQs+r1ps/kAc1Q9Es=;
        fh=09R2y2+xTJT0tX6pNao3qPtRvPyGR3I85OkzZ/DDuN0=;
        b=WxhIl1gPW+xXMI7Sm2+w9YTusn2Qj4uAcyl78PWQZPBa9tcGTeiYCAzFogW5a3QXGj
         Zwwvkk/yS8vAKQWd/p7rlLb6WkhhcDUp27Luop1M3kZNzV9m20uH2dHO/Igvm03A92li
         RFMuk1GaURQkjZU70UTMCeFu2NrWMKa418fK2zyiVzMSthVZhTQvnFSQoGbYw0BmREqf
         KGzw3+iWsTo/kQ/LB0A77kisKmXHMNlo523Cjp0XBPd8l9YlYj1ZSnPyhRutyWqdIvcN
         w8ibvDMUwvJVT0XYttS1kZVAI8+FqzLervQF9X1wfBXMv/NhVIE0BvXGy+NoipFFHa3V
         yWqQ==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795881730; x=1796486530; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NHGpgIfT9gkN8XNOZtZ1BNbjuZbQs+r1ps/kAc1Q9Es=;
        b=ZT6ajTqQYml7cl/SMnmiKzIjen4MD21ANtw37Zi/LN37orzOHLFl+l6BRRmmOFfVUt
         vQndsIhc2VApQ+542msagnvgkDyuGThv9G9hzIPDlFu2Tt8OXC8iuHcBDmi703F7DdoR
         WnBNaaHykQ1me5mhDifr3kFBEK+oDsMinHwTFL++cgibSJ1uEPw4/UWX3enV1WTTVM3J
         BodE5Wn876+WYpi9nruemzEgBR0IGBHeiflQHu7iyxKyNRG1Rsqq7TQ+RwChXJCzH2kO
         AQZOFOvboX1Wa8Z+YQEnnMsMlo2cLuL8U4W8WLbyJ3C4CH8fX9GGaW+d2ImXB+/XAgDP
         rbNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795881730; x=1796486530;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=NHGpgIfT9gkN8XNOZtZ1BNbjuZbQs+r1ps/kAc1Q9Es=;
        b=wOZSxdCS3H0R6YKO0rtPMMWdtZ/I0EVb75p9ph3DveOPaBSUrpNgjqpqgkk63EXj8i
         Y5JAdJu5/doM53S4xtSiN/YRGRrzsdlFV2Dddnh+n5Sw/zMp+WS+dmpySf1CBmJRURm+
         JX9FK7e6DY4fabpE0esTv9wCzBXz+rr6aQwHJ4xxTN6srQ7kJWKM7BoWixuMrqjnOQ5T
         Y5WjLFKkkW1GVwG5WgoJpQFzagpabcbeotdFFWZXeKJjquGWQDSAYz+TbpQH7XAmdVDl
         TU0Xun6QBn8A5pYGXimnM5Lk0FuJmALN67hZUftHWnHOyKfDJx+m8EyZ7cXpxGgHq4S4
         Ap5A==
X-Forwarded-Encrypted: i=1; AL+hErGLwMZt6lNkslMrsMfDBUOTPR4VwdGjiQlYNb4LXcKFME4X44IrK3N8ldXA5slddQXwfM8SFGEdMSdWdeKNS3WI@lists.infradead.org
X-Gm-Message-State: APuU4Z80jUzPMn2F7V2VNC72XOy172FLc3Ypi+CvEuD6TgpPAbI4Tn/V
	W/Irv1k7K4Od/ZcHBvuFfAtWPpblQ9RVh2wWL1Igj5Gfm3mszCmEtSEPs1Gn1NPqI5yvAcL61rP
	llPXRJ7CPpQTupJBeg6aXWQUGNWP1N08=
X-Gm-Gg: AZFdTZcWDnj0Xrii+vAyrQBLGkelDRC/jc659RD8UGt163PcoFgbuuQysyjzUDkvczB
	Aqm96gkUcAxCQLXqcDyS4Vvhw5Y/Dhdfiki6D3GLAPU5DS4y4zJoLOVpumRlqu8d3KckM4AzHb9
	OHNLyYbe54j+7xCDyHbedIEfZweKyXMoRNMrPsn+sLe0gTSbkd+oCVfeLwxENzouR5kl3rM9Rsy
	9x+hP9bU7JKdTGObngUN5H8b2gMMMK1MMoMoYh5FFb5xzVbLk6oW2nVsbJSWQnW81cdIYxLi6SV
	J9h84xUVZ8H9CQ9fcj8edvUQec5URpIYKPq+s3FHorQ7YfKqrw25nYo8GFnhEsjcNs/r2TA24QQ
	IRRa2k+zrxECU2qFztYdnwcF8v61A4Jo4+fmdDQXyGFHQZPLfdBZKIBJvqZdzPu2i9lIFHnrvTq
	3wBqkLPgnF3Dtm2h3dLtdwimMgYXdgG0ciefQXfSD71c+wjzML5H+/
X-Received: by 2002:a17:902:dacc:b0:2ef:d54b:fb64 with SMTP id
 d9443c01a7336-2f03f16ca9amr296567885ad.47.1795881729557; Sat, 28 Nov 2026
 08:02:09 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261017182455.1884-1-aamsdoumani@gmail.com> <20261017182455.1884-3-aamsdoumani@gmail.com>
 <awnPKRtczyTiEcN0@willie-the-truck>
In-Reply-To: <awnPKRtczyTiEcN0@willie-the-truck>
From: Abdalla ElDoumani <aamsdoumani@gmail.com>
Date: Sat, 28 Nov 2026 10:01:39 -0600
X-Gm-Features: Aa3M54p_u_6mkEHPaD6ExPttp73kj64YHWdX--Ern0ly-UwQ8x2k4BuVhLkwJnc
Message-ID: <CAB8CcCh+kCbC=5mM6ueqObnDudAkXAw+dv3oG01MdnKUC1__5A@mail.gmail.com>
Subject: Re: [PATCH 2/2] kselftest/arm64: Check that PR_SVE_VL_INHERIT
 survives a second exec
To: Will Deacon <will@kernel.org>
Cc: Catalin Marinas <catalin.marinas@arm.com>, Shuah Khan <shuah@kernel.org>, 
	Mark Brown <broonie@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
	linux-arm-kernel@lists.infradead.org, linux-kselftest@vger.kernel.org, 
	linux-kernel@vger.kernel.org, 
	Abdalla Eldoumani <abdalla.eldoumani@ucalgary.ca>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261128_080210_710421_65C1CADE 
X-CRM114-Status: GOOD (  13.59  )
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
X-Spam-Status: No, score=-2.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 27, 2026 at 06:42:49PM +0000, Will Deacon wrote:
> Since this TODO list was authored by Mark (Brown), it would be good for
> him to assess whether or not your patch implements what he had in mind.

Mark, I took it to mean checking that the flag survives a second exec(),
since one fork() and exec() is already tested. Happy to change it if you
meant something else.

> I can't see where the initial parent touches the prctl() and the way
> you've added the fork() before we even print the selftest header looks
> a bit weird to me.

It's in the existing part of prctl_set_for_child(), just above the
hunk. It sets min_vl | PR_SVE_VL_INHERIT and writes max_vl as the
default. The middle process never calls prctl(), so the grandchild
only gets min_vl if the setting made it through both exec()s.

The early return in main() is there because the middle process is
vec-syscfg run again through /proc/self/exe, and it can't print TAP
output. I can move it into a small helper next to rdvl-sve and
rdvl-sme in a v2 so main() is left alone. I'll wait for Mark first.

(Resending as plain text, the lists rejected my first copy.)

Thanks,
Abdalla

