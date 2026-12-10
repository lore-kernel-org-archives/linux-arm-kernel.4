Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92688606A327
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 14:34:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qW7EX4dH;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X/wCAcN/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=nIIxWid//xouNM+/0w8Udt+x8p7EWH0YZofejguhnPY=; b=qW7EX4dHqPPyaB
	nDmntTDVY1Sx86pWPa6TT/i+RnZzicxokfqu2ZzJUtfJ7XsHFwz3attTkpsyQRK4UNmPrh/Bln56B
	g/KVBSto3N/GMBpV9vpURQ7V/HKo9LtQ1GzC5REmZr3sG1sbMTAHty1aJUR0xOuoDJ+d4e2fd4vAG
	HJ/VXuh6VxRTTo8PF7lL//hQG3L7miugSugh6MO4PIuOEpJkXmk/QDSBogs/jwbnsMJKOXlB7EQfV
	BhbS/hkN+Sc6GfV9AGMTr8vOOaTEehC6Tp+uZd3PpUj8tueMYvQvwKep6ahR+85Z7Dkh2r5FL/VbX
	fuiEb7a69uV8CQCE0A5A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbfE0-0000000FXeF-2qaN;
	Thu, 10 Dec 2026 14:34:24 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbfDz-0000000FXe2-10kK
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 14:34:23 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 35ABF62A3F
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 14:34:22 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E22E61F0092B
	for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 14:34:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796913261;
	bh=nIIxWid//xouNM+/0w8Udt+x8p7EWH0YZofejguhnPY=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=X/wCAcN/odkOfCrpB7Lkm8kYCNCEVWelATZIXXhkWjJD4YW/cPZvVeyiUW9faZ014
	 WBX0LMv9jGedGjR0ZN7hvv8cAEthqDGKeNUdxKvqzbwT/9QSQeYbudL87K+Phi8UQX
	 u7apMbcoFffV7i0cBF3R3ZOMlokeWlliO99yfyqQeOKdNbw3GLQmJRKTp3MNY+Dhe5
	 c+3dtFSFXcrJL23kvvczYG7Z2ZfPyBy5ihHAgESYVtqGYZlEsHKZNxBrU5B95Zadcb
	 zvunoIkderPIea/C1+f0b8V88s0v+IO0VEeNfco929Qf2Gck3T59YOAQ4dh4Ko6Ulx
	 b19jpPycokNRw==
Received: by mail-lj1-f177.google.com with SMTP id 38308e7fff4ca-3b040694fe2so6203661fa.0
        for <linux-arm-kernel@lists.infradead.org>; Thu, 10 Dec 2026 06:34:21 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHJ9M0RCPrakfAyTWoWyzLzUqv/omWGl3bkpEHMmDR8UTnUwFJlelkdwLnx26Hxwiir/tAEibedoKPa92XjF8GE@lists.infradead.org
X-Gm-Message-State: AB4q+uHlV6rGgCxNYxwM7o56set7v7teCGZE8ipHAf2gVZyadIyMdZet
	t7neK3k2ZUFbGU/55l22UiMVR/uxnrJpajQVvCel4QAJrwOiSuf4taEh03c0L8CdftvP2bqXCLL
	vCYPYHcy8Lktp6Iq47yq/sD/jE9K50Ak=
X-Received: by 2002:ac2:57cc:0:b0:5c4:fead:5f44 with SMTP id
 2adb3069b0e04-5c4fead6019mr407714e87.57.1796913260742; Thu, 10 Dec 2026
 06:34:20 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261206214510.210859-1-enelsonmoore@gmail.com>
In-Reply-To: <20261206214510.210859-1-enelsonmoore@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Thu, 10 Dec 2026 15:34:08 +0100
X-Gmail-Original-Message-ID: <CAD++jLn-kbMddYzPr7wnhhG74QPtDth2tOW6nuLiL+N6moRi9A@mail.gmail.com>
X-Gm-Features: Aa3M54qK0_byadrDm7gznQctwxPqwjeffRZjV77u7bK8n6TtOpDmv7LrQnySw50
Message-ID: <CAD++jLn-kbMddYzPr7wnhhG74QPtDth2tOW6nuLiL+N6moRi9A@mail.gmail.com>
Subject: Re: [PATCH] pinctrl: sunxi: replace GPLv2 license headers with SPDX-License-Identifier
To: Ethan Nelson-Moore <enelsonmoore@gmail.com>
Cc: linux-gpio@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-sunxi@lists.linux.dev, Chen-Yu Tsai <wens@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 6, 2026 at 10:45=E2=80=AFPM Ethan Nelson-Moore
<enelsonmoore@gmail.com> wrote:

> Many files in drivers/pinctrl/sunxi contain GPLv2 boilerplate text in
> their header comments. Replace this text with SPDX-License-Identifier
> comments.
>
> These changes were largely scripted.
>
> Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>

Patch applied.

Yours,
Linus Wallleij

