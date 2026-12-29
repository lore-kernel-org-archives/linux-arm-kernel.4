Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6537606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 19:10:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pFwBLSJs;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x+Rs34aq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=pLHKdmknMWdSUDHuKI5EmkbDtpKWOmfHkJeiwFFM//A=; b=pFwBLSJsBstuzY
	hajfFzQD5/gs1v4iAUrdsFTqFe0XAE0kPN6AFbQelQTZDsbZmi/yuyPqxSJTk4ZSa0bJS4JG1uuPA
	1z5yqnztIeqM0eMrGSB3tDKbFSnCLbvT/ki84Emx2O/JDjFtqcze3am9sIXkN/fA7VdFaoi+VY+Qz
	4No2xsHQxQioBwG9UXPbsgnRWzDVRgQopR7/zSnQlwI/uh8dAjCrF76A3EAg89rCNyBAiRD8PFjQA
	5RDOTw3rYu5OFQ0gtEwiyCqmCtUAIlX0XuzbLU12ZR6TUCIDh4OmXAHX/R/O2gacVNLDjmHe+Ds9w
	kEPghzadmc+9m8xSbwyw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xicai-00000004SUd-2515;
	Tue, 29 Dec 2026 19:10:36 +0000
Received: from mail-ed1-x530.google.com ([2a00:1450:4864:20::530])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xicaf-00000004STi-2hC6
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 19:10:35 +0000
Received: by mail-ed1-x530.google.com with SMTP id 4fb4d7f45d1cf-6ceed510723so6892206a12.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 29 Dec 2026 11:10:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798571431; cv=none;
        d=google.com; s=arc-20260327;
        b=OXLZzErX3A3R/7YyI3UH7rLGDOg5cda9MqtOZ7+IEkBh0cF1hWSgjhOJoPDDf/YGca
         5N8XFZ4ZFLbM+6L/qT7OlSazf1+PddWZNJnl8jPFBxN/miWxPIrO7ZNf73DfjsmbEiaq
         RODs8XCBgBC6c/I6aECSOklPQIkhoWch3wJRf6n7ZG2kH77M5wwQsjJZNcCA0i5S6uKB
         OF4vMLrn3GJ9ruwcUQdaefSurfET6IdWOxPMhIaoRr7kZw1YLuCwBNrvxwZwsShuriFo
         bmrFs1uM7jW3TLn58XaLAXpzqatSGyl7qCJKu/W2o7/q5A1gyQikTr3x7uG8QR3U2JqS
         pdNw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=pLHKdmknMWdSUDHuKI5EmkbDtpKWOmfHkJeiwFFM//A=;
        fh=DpF03b2TbdEs+Qo95y0DfrWEYlCVtYzxNV3WE1zzpzU=;
        b=Yz+8hUgy/+Ey6VHdhyPDwpt7o10Kv/Dr1SeWNtCj/Sm0kU1DLMRMR1oQMCEQ8meSwK
         YBF8wutd4gCyIW2fSKGzSQcqPgh1CMzagBMyYVOGK6BgSTjxjcGn2+jZh3H1xM6XFqq5
         e4QlxiWuHIfwZBDMuTBMWqzTSFbKfG39EiFugoTZ1lhNTIkNeSiIXpERGaIfDfWdOVnc
         tgORLmzCFN+tquxKZremXIfLkqZegLlo3W6f/wWcMu/AhmBimArqAzRWYDgCKGVPaMMU
         Kp4ELepDg3Cox22pLXHVFfFyqjbd1I7m8bygagm6ItPSq7l34Xhf0d6HsQy929gB22+h
         vZNA==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798571431; x=1799176231; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pLHKdmknMWdSUDHuKI5EmkbDtpKWOmfHkJeiwFFM//A=;
        b=x+Rs34aquALBwCntflYUhbf1RxWYCUMocgk14gr1/uf9q7EIMq201iVw8Zu0gojkyL
         W4xmI2XRbF6jckNEicpbR7HyeSxIHMvFm+q/NU/TuhRNVjdUP0GEw3zIs/qba8J4oJY3
         AtPQnTPOjiv++ysd9Hw+tXZU/mRwnc2mHHrEzySOK6QbO+NnnVxYQDteQxK2B0lJaruK
         daoTsDFa1apQVwGGYd+UEJLQLVsWPWWTjDf756MmtV4NbE8iTBF4cPztXDRlO7GEaLm2
         WQVYeHmgcyYTQ9MFUr6F3zhlPkkAuO1A9rP4VhE09mdhLB3I6B/zn5R7NWQHUpUl6KBP
         JxPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798571431; x=1799176231;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pLHKdmknMWdSUDHuKI5EmkbDtpKWOmfHkJeiwFFM//A=;
        b=PxInEdTkPjXvW2Ht2MzhRFRrYakoY0IOB358MiOkTpq9BjQIRLFkYTtU4no3iPRh33
         uFKzXZeXz03J9bA1NaDvVu0FYgfE8HsDfXdW5yyrg0FOfSc48hsl1sar0pCituV/Ty32
         tk0Bg561HNSOYIhUQsM/0CeMl4os8ipN5ez2do3NpyGVM5YwvjxJHWeZnk3jhUXMdfTq
         M8ltmR3iM0yZG8D0g0bOEXozgf3g25/qHQ54ZINLDfXeE2v+n2trVOzhvK4sEeFms9cF
         TzWxRTjFg5nptztkh+YsiIPNyeII7IvGUYelTOWFpqlF+BHBSdc8nYhy86BA57bWE9KB
         ItvA==
X-Forwarded-Encrypted: i=1; AL+hErEFdWJO2TD4dQWFUVLYGT1Cu2Fvp6wZE0P4mXE/9lL6ChTNIO3x3eSFiJFw5HvWFHVIFtiCZER9YXATojitpiOJ@lists.infradead.org
X-Gm-Message-State: AB4q+uHV9gIlMxBPPquj7KrHIQ1HfO/GcxVnsU3sl6IDGPEQnIDG0VM9
	vb/3x7865H4mrl+wK7YJ/qIOuIT/HNuruyFd+TAO0Ae4LvBBn6zkLbr0U5NyLDln4ZvcoRWn7vI
	XFpVSQaHsVmeiHqzpa2l2RSmGfdGctfk=
X-Gm-Gg: AZFdTZeMPXEdnH4PFNiidKTKfF/0daps7/G0QGHMXdOvmL/dvm0xR3tr9Y3qOlzwlsF
	vBST4IgabhPprvveI85/fLoYyIvE+sbTMzTOBbkNFXSKa/XnRXV01rXqPixVojP6IQ2mOao1Xtv
	Npr3of+wo8nnGgctkmbi7cQL7N3j5Dp2RRw1s7HhsVVrW41JFJpojB9Ik/qmbmIIuGf6905wo0p
	uL5zEay8nqOIXSC+Mym9nThPi+qMdsfNZkK1nX5MDyCnPajCb9zO6eBuEUtF5dYwzlThXcyNvF5
	gj03AAE6TmIJ+JUcAZi9rbA/0D6uU2LTYWc9DLxS0O/AI4GqXuPRn2xum4SXjT1MB5HpL9EvL7g
	/gR7efbwYeR6GC42xHyul/uTjfrbd3kcv8CPnrduqoA9lMIaJ9hzx3A4HY4Yt4zt2mzrlBTXokm
	0OMUHrIPhl5QjArQ==
X-Received: by 2002:a05:6402:1e90:b0:6bc:5423:2976 with SMTP id
 4fb4d7f45d1cf-6d2fcc616c2mr11380792a12.2.1798571430931; Tue, 29 Dec 2026
 11:10:30 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <CAKy8djRxp33J0PgR3yBhefF93Ma1Yv6riNC+1Q3ab9gOsgR+Vg@mail.gmail.com>
 <azJrwjyrIkxkaK5I@gmail.com>
In-Reply-To: <azJrwjyrIkxkaK5I@gmail.com>
From: Vincenzo Palazzo <vincenzopalazzodev@gmail.com>
Date: Tue, 29 Dec 2026 20:10:19 +0100
X-Gm-Features: Aa3M54oR5SJK0qfUdf9kSfGO8csrvrbPZqz_J8X63T0GZ4g_4WTAbKxAeh0i1go
Message-ID: <CAKy8djQSiYUQHZBS+NLn8M-Z8WpR9pH9TMKsDE9a1ZGRFZQsaQ@mail.gmail.com>
Subject: Re: [PATCH] wifi: mt76: mt7925: fix NULL dereference in CSA worker
To: Gris Ge <cnfourt@gmail.com>
Cc: nbd@nbd.name, lorenzo@kernel.org, ryder.lee@mediatek.com, 
	matthias.bgg@gmail.com, angelogioacchino.delregno@collabora.com, 
	stable@vger.kernel.org, shayne.chen@mediatek.com, sean.wang@mediatek.com, 
	mingyen.hsieh@mediatek.com, lucid_duck@justthetip.ca, 
	yu-ching.liu@mediatek.com, leon.yen@mediatek.com, 
	linux-wireless@vger.kernel.org, 
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>, linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_111033_688896_BA3E9D04 
X-CRM114-Status: GOOD (  16.84  )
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
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Gris,

Thanks so much for the feedback!

I checked the Ubuntu nvidia kernel again. The patch does not look
landed yet. Noble is still on linux-nvidia-7.0, latest in updates is
7.0.0-1028.29~24.04.1, and the changelog does not mention
e238cb144718. There is no linux-nvidia-7.1 package, so the stable
backport to 7.1+ will not reach this Spark by itself.

Cheers!

Vincent

On Mon, Dec 28, 2026 at 3:01=E2=80=AFPM Gris Ge <cnfourt@gmail.com> wrote:
>
> On Mon, Dec 28, 2026 at 02:22:50PM +0100, Vincenzo Palazzo wrote:
> >
> > Adding one more data point, this time on aarch64.
> >   CPU: 9 Comm: kworker/u80:6 Tainted: G O 7.0.0-1025-nvidia #26~24.04.1=
-Ubuntu
> >   Hardware name: NVIDIA NVIDIA_DGX_Spark/P4242, BIOS 5.36_0ACUM027 06/1=
2/2026
> >   Workqueue: phy0 mt7925_csa_work [mt7925_common]
> >
> > Vincent
>
> Hi Vincent,
>
> The bug does not impact 7.0 vanilla kernel(the `mt7925_csa_work()` only
> introduced by 7900da40e315 in 7.1), it seems your linux-nvidia-7.0 has
> backported wifi patches from 7.1+.
>
> Anyway, nbd has my patch merged into his/her branch:
> https://github.com/nbd168/wireless/commit/e238cb144718f05f637162aa81b2e83=
d78ae5e8f
>
> So I would assume it is on its track to upstream. And the linux-stable ro=
bot
> will backport to 7.1+ as stated in commit message.
>
> --
> Gris Ge

