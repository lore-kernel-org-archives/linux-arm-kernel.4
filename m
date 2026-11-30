Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF7DA606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 21:09:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Cjr+k6qB;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WaCU3MYT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=0XDo/y4IHKlvsfR2+bQ4x0fd21eO1wYvx60UxzLCdYM=; b=Cjr+k6qBt+HUnv
	GV4UMNXeOh9bRZHtOvclkc3xTAXvnSYyB16NILSCQAcxqYJzvW57bVnr0jm+lEbc2gYAw4HHEmPMS
	oKP6hRICyIJQ3Tfx6db4FA9QeuL8tmCiG6/jcmE17gOosPyIE57PYRoQWhObpQXVvpvnRhZmPHZ5u
	TMixs/NobapvqQ5fZhN+cSS+xalQUN4hW9T5i10hsMhWVDLwAm7qVOpdgCxJL6E0kiGQWAFqeW7Eg
	LsF9ivFEPJ1fKmm+OBLyNJeoIAmi5hpOao7eYfy+qX7OiCxjs1zuLnyo1G162OtrTM3uM0q91+Z5H
	BCKuXUmzixZmnRXkfAXA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY8d3-00000005qfV-2sSC;
	Mon, 30 Nov 2026 21:09:41 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY8d1-00000005qfP-32NT
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 21:09:39 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0790444E7C
	for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 21:09:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DF8E21F0089F
	for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 21:09:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796072978;
	bh=0XDo/y4IHKlvsfR2+bQ4x0fd21eO1wYvx60UxzLCdYM=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=WaCU3MYToyAY6S59jJE0uRwNVprN7Vwx9uFd5OYgPYdNYsmbKkKbXW214mbF5ngZi
	 /d/B0xdOjie5bem4b/fZNfr5E266rNtM2Xhi3iyt+2FjcDyoHx8tHAjr0mQWTBKw/M
	 6Xa3uy8WLbBayrZ5CXrgptH/Pg1aNAbxrRaYLlxHNXB2zbSSydyJb4A7GKBr1F75Oq
	 YbTv+276HdoHcCldX0/lVdl0jtEwf8t1p8mmUWIUCO0Y17VkiN0RfcI5pyVF/EsU+l
	 tsB9Kb2CQ4kuiDx/5mjWOYssQ7/JObyvP97t6RJZGFd7sdqBYvzYTqaG4b0FpjEU6t
	 0ApJpaMDPiFUw==
Received: by mail-lj1-f181.google.com with SMTP id 38308e7fff4ca-3ab3b29a298so92009441fa.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 30 Nov 2026 13:09:38 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErE1SPcQhDhoJ7NTAt96NOFL7caOou1cprrBvafuZ8MPcS89Iav8RFchUtgBypRUtaNyyR/8bbGcKAu1Yw0AEJdq@lists.infradead.org
X-Gm-Message-State: APuU4Z/MZMWBhWrIYME48/P/ZrAgFo4bNyqEwWwJoj79WAFn71GFNxuI
	Fi3OruvgQme0N3uLHhUDVg8k4xQ9wdNj06jgnvEtV+x3yZ+kMPqy26r9aU2EGh+yEiqgVmtD6Dh
	rMiQJxHPL7iqnohcxqL89/T8ZdTxx7Pc=
X-Received: by 2002:a05:6512:304a:b0:5be:4d35:c4c1 with SMTP id
 2adb3069b0e04-5c1bc844ba8mr10186884e87.12.1796072977680; Mon, 30 Nov 2026
 13:09:37 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261126154529.1599568-1-alexander.sverdlin@siemens.com>
In-Reply-To: <20261126154529.1599568-1-alexander.sverdlin@siemens.com>
From: Linus Walleij <linusw@kernel.org>
Date: Mon, 30 Nov 2026 22:09:24 +0100
X-Gmail-Original-Message-ID: <CAD++jLnq9=9Ft0y0ZQzMdv5-pJ6vHtagz+TjKita5NBYKmGp-A@mail.gmail.com>
X-Gm-Features: Aa3M54rEkcmqaGCcA9mglWkG2Ftt_CoI1zqwJRXLdrksiROHyiZqbjn4P822dr4
Message-ID: <CAD++jLnq9=9Ft0y0ZQzMdv5-pJ6vHtagz+TjKita5NBYKmGp-A@mail.gmail.com>
Subject: Re: [PATCH v2 0/4] pinctrl: single: follow-up fixes from review
To: "A. Sverdlin" <alexander.sverdlin@siemens.com>
Cc: linux-gpio@vger.kernel.org, Tony Lindgren <tony@atomide.com>, 
	Haojian Zhuang <haojian.zhuang@linaro.org>, linux-arm-kernel@lists.infradead.org, 
	linux-omap@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Lee Jones <lee@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Nov 26, 2026 at 4:45=E2=80=AFPM A. Sverdlin
<alexander.sverdlin@siemens.com> wrote:

> From: Alexander Sverdlin <alexander.sverdlin@siemens.com>
>
> These are follow-ups to commit ad2093840ca3 ("pinctrl: single: don't leak
> group/function tables on consumer re-probe") in pinctrl/for-next, which
> this series is based on. All three issues were found in code review
> (partly while reviewing Lee's recent pinctrl-single series [1]). None of
> them was reproduced, so the series is compile-tested only (W=3D1, ARM).

Patches applied because they look good.

Yours,
Linus Walleij

