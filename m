Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35157606A327
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 08:13:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1iT+RPyS;
	dkim=pass (2048-bit key) header.d=tomeuvizoso.net header.i=@tomeuvizoso.net header.a=rsa-sha256 header.s=google header.b=V4ASaDw3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=s4hzlRtpFumMi28BPnkRt4rxIB5TW40dDVHDiESUteg=; b=1iT+RPySqb82Zo
	SQ66n5zTRQ46vXO0VYml431NGnltZyOCOdRSRctxM/fjACBCUNKQoLCU8YL9zyigb0WjRFKTSVls1
	Id8XSNsaK01c+K2OgSutI9RO5g17vSx52VZb5O73lvWw35FE7HSjhRF1zZmkLYadvr1X/Ckp3+02s
	XMtUXqk5gJ9HyzWKIMaltdDoYXeeGOjowfHD3IxE3Q+rYPJHuUWuGo3kYxSkNn8Bj7YoNLpHdZHZN
	YzNKOZkDv02UQdPrrrudgme/riW7kEO2lW1WcaMalwgj/3Xwrc3faFfSEF6wxIr2rdRDLUSe8zHqI
	8fD92BUqel0TITk5V4CA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcei9-000000047nn-1Lmm;
	Sun, 13 Dec 2026 08:13:37 +0000
Received: from mail-qv1-xf2f.google.com ([2607:f8b0:4864:20::f2f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcei5-000000047n2-3gs1
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 08:13:35 +0000
Received: by mail-qv1-xf2f.google.com with SMTP id 6a1803df08f44-9213f004a14so31630266d6.3
        for <linux-arm-kernel@lists.infradead.org>; Sun, 13 Dec 2026 00:13:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797149612; cv=none;
        d=google.com; s=arc-20260327;
        b=mrGGffq6wUNk0VDJxLUHmXZPTknxwVMH5QD2Ag/WHEUGbslZkWODUgR+J3P7wRaykB
         diNd1zfE1SDiYRymPJz8ART8MGcRo+Gt0gH+QGKtoGYJqiCSzUNhEW7R+Udz2no+L9/N
         wey7Go9DNz+nwNXPb+jJTcb3shXLTDp0kuhjwz3tp5fzGG0OKf5Kt0Mbfi1rGfd/bhOr
         3/ZZMMAnpu5/kyoJxFhglcXkwqS8GmrCwNrNoV+GzY4iPCgTaTb+vzQqE1KPruQkczHP
         tiks6cd6cGYAPPR3ddPlXIbijrozDntqsDeLiGHmHn/Nqwe20deFphxH9lIyPD5/Ahfx
         B6Kg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=s4hzlRtpFumMi28BPnkRt4rxIB5TW40dDVHDiESUteg=;
        fh=KQ4T3aAMSPhSKr1ykSayInHLDFwVIWEQTb+aGM+oUSc=;
        b=JE3HEFGJveDK+hyTOSHsT4wVtMCaGIxTQUM3/U6mEWxZd0xqrI1WjwUlPgGqMj6EBq
         TrMvJb84NClJ7a2JGJxjxhqhdDIi/+cq3ionRsxTR1Y/qRGCmubPXGgS7JkdyURU9/A+
         uGGxnuSqj/t27YFokEi3iEbTMW6lfDD8S7B9c5bmud5FqfI/QzCrkzhRgZFQWMm5fjnA
         Yw3Zx6E7mPXXfq6PDi0tu0ODc/Qm233m3RWNJKHPJjcGeCd4QKa6XhW6mFxlwZ5Fkqs5
         pbUU9Ky5lrsQwWpEUwzDbT2lHRYnqwqv1irkNhYH8z8QTmw4gwbVkb+6igca0ipvA4C5
         mHRA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tomeuvizoso.net; s=google; t=1797149612; x=1797754412; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=s4hzlRtpFumMi28BPnkRt4rxIB5TW40dDVHDiESUteg=;
        b=V4ASaDw3zlDzPFGmIkry6eJF6+UCvMMvmqBQJkNrMOCALxerU5mFLEt4U/IPv7LMOA
         bBZG+t6M7opQQQmC2YEFV4/yzKSU/WKP/CxlATWH3LuiHwX1C72a3j1vm0HW4bQ5pNb1
         AviDGUpE9/QyjkB5J/pjsX22YCofGUTjGq8LkdXuA2KYBSuZmbnvY8vWEwL07MJxb3GA
         IaoIAmivmLSPkuwP52m0euJfacCem31gMxWb1s/XeJMwiHriGCuWBXeiQ26y+ecHhp8G
         m0x82d+Vd7tLzHcbSJJIMoT9LMJnevB1HvL8hp1BkuvQyduLeIQcZDz4MpopdJeapwAf
         cqXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797149612; x=1797754412;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=s4hzlRtpFumMi28BPnkRt4rxIB5TW40dDVHDiESUteg=;
        b=x3BOG51+ZKj5emKNm8dDXR7hcOmkug0LQ4k/ED15PMYQjFexI9d4Eu6iRSQnoDJgJq
         og+PM4lnNPRwok1BprhZly+i/t912h/lCthdt23PUWcQmtX3hmK2gWy5K8db2NygoPQP
         ef+tMR+ZMHdzfMpwWA+wLbITd2NEIUudlBP0XdNYeUN7k0saC3+1N5ZYx5sAYhNwigjO
         lwl8L4a3XjUqg+vzFgGh2JkDJJ9Na6BbK+rRN6sjy9m1IS8RLGC+45tFm2xfofKASa3M
         SFWK4YciOi+DyC6YdBO4dQHrCBqWuXGTMMA/AxZK0Y1CKj3ytlOTWAPVPavRI428v0Vp
         Xsuw==
X-Forwarded-Encrypted: i=1; AL+hErGQmlDIQcp6v/9ovXZRrPYlmDdL7bCBpsUoIsk6iiZRzXFXQvzWYUw1ZijtYyfBgVB+hL+xD6DloeKKumjLC1fl@lists.infradead.org
X-Gm-Message-State: AB4q+uFQhySjnr1Jcu05LsJImMT7zrvfOywisgk1Y7H9X5dXcyb8DyDQ
	4L5ucpvepv3XgBsYZSgDSGB3B3Pl4IQ6O7zDyRcblcXTKOOHfcKEpNyuzP8+pSnFYMXr3m7rTBL
	6eYx0Aw4WJpwhcBRmqwm5NxVi1VNjzmtuX+l6u3RxtA==
X-Gm-Gg: AZFdTZffPabtN+vJMmoIXokK0mLc/JfiRz1ZYB8IM3liLrO0wik1jhY28tLVnmlIDVG
	EZgByJRHjkDlczg0/tNHKURodO2cppTUNgH75766bMxWRYOnzrWNYGgYLbIgIIwnUwkxnEKRJlB
	HYGQL7fWSvJZmUZwNpAoZx1g/EC4uXKygTypt92iv8m0d4/Kqkf0v+U2v55iKKcyJaPHXAkjb2f
	lSknLFmf2r2PkEpLGvwKTiXwlBGwFRQIRMMEW2719rytVWabYtDQh7B67XuSJ5TLTnksxbkIF7M
	th57kMq1TTHqEofegTz/ogvhv5pL4LzDMPW1HlBCtALU+LpIbIKZB1sj5H57H8OR8XwP0WpAlIO
	IL8Qioma9I3SMIVG3E9JkeUM4ewqAiLGz2wlhfypawnCzIgYxZ/RvRzKBlPpsGKL2G4okdpY16A
	CRk345ORiu/MFNFzWLst0=
X-Received: by 2002:ad4:5d63:0:b0:923:c228:f9b5 with SMTP id
 6a1803df08f44-923fc000da0mr56041106d6.10.1797149612158; Sun, 13 Dec 2026
 00:13:32 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <cover.1795478392.git.gahing@gahingwoo.com> <c57db6883bb9c977f65d34569f1ed9cb5405bdda.1795478392.git.gahing@gahingwoo.com>
 <13dfc467-1f95-4f86-9d01-8a5830007d51@baylibre.com>
In-Reply-To: <13dfc467-1f95-4f86-9d01-8a5830007d51@baylibre.com>
From: Tomeu Vizoso <tomeu@tomeuvizoso.net>
Date: Sun, 13 Dec 2026 09:13:21 +0100
X-Gm-Features: Aa3M54pjCKILWuW5uYOlampb9iamH3UwZmnBMevQ4pmPm4oj3f5ukwgkPzMwuZI
Message-ID: <CAPsqS2T7WE-DJqot-FoL6z4CfP_w-3jj8kFG=FJh+BJWmuoCxQ@mail.gmail.com>
Subject: Re: [PATCH v18 6/8] accel/rocket: add RK3576 NPU (RKNN) support
To: Daniel Drake <ddrake@baylibre.com>
Cc: Jiaxing Hu <gahing@gahingwoo.com>, heiko@sntech.de, robh@kernel.org, 
	krzk+dt@kernel.org, conor+dt@kernel.org, joro@8bytes.org, will@kernel.org, 
	robin.murphy@arm.com, p.zabel@pengutronix.de, ogabbay@kernel.org, 
	zhangqing@rock-chips.com, royalnet026@gmail.com, sidong.yang@furiosa.ai, 
	ulf.hansson@oss.qualcomm.com, abel.vesa@oss.qualcomm.com, 
	sebastian.reichel@collabora.com, chaoyi.chen@rock-chips.com, 
	shawn.lin@rock-chips.com, finley.xiao@rock-chips.com, diederik@cknow-tech.com, 
	alchark@flipper.net, leonard@lausen.nl, vlwwwwww@gmail.com, 
	jeff.hugo@oss.qualcomm.com, dri-devel@lists.freedesktop.org, 
	linux-rockchip@lists.infradead.org, iommu@lists.linux.dev, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_001334_072327_6DDDBC98 
X-CRM114-Status: GOOD (  16.57  )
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Nov 24, 2026 at 11:26=E2=80=AFAM Daniel Drake <ddrake@baylibre.com>=
 wrote:
>
> On 24/11/2026 00:01, Jiaxing Hu wrote:
> > Add the RK3576 NPU. Its PC_TASK_CON has a 16-bit task number, with
> > pp_en, count_clear and last_layer_clear at BIT16, BIT17 and BIT18, as
> > Chaoyi Chen confirmed:
> >
> >   https://lore.kernel.org/all/4f300b78-d96d-4d98-8819-dc292b0c9b97@rock=
-chips.com/
> >
> > Add it to rocket_registers.h as TASK_CON_RK3576, generated from Mesa's
> > registers.xml, and use it on the RK3576. Count the cores in rocket_drv.=
c
> > against the match table, not only the RK3588 compatible.
>
> In the corresponding mesa change:
> https://gitlab.freedesktop.org/mesa/mesa/-/merge_requests/43804/diffs
>
> You had to tweak the header generator to allow two register definitions
> to exist at the same offset.
>
> From what I can see, Mesa has another way of allowing hw-specific
> variants of a given register: variants/varset used in freedreno register
> definitions. Have you explored using that?

I have given a look to using variants as you suggested, and it ended
up a bigger change than I was expecting.

I propose to merge this series with this single register addition to
the header, and once Mesa has a more evolved way of dealing with
variants, sync the kernel with the generated header on the next
opportunity.

Regards,

Tomeu

