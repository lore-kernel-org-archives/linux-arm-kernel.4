Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3178A606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 29 Nov 2026 23:22:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sDiz4CCH;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kZBO+hgF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Cc:To:Subject:Message-ID:Date:From:In-Reply-To:References:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=O+4El239IsJv9Sstfb1jBiBJ95s/FRc26qaOlf8TOpk=; b=sDiz4CCHBdmVjd
	BCeDRpTmOgzLevfsr1i5cwEct5c8NcNSslTsM3Vr5DkU4/VLimzlz77/Uivhbq6XcNPHTW2rzG9Lq
	fQQlFscEcXvYtq2rx++0mVwdry0iwzKwKysXEAXhxKEIJZ1mnT9r98i/36ELvL1RbzuaaTmUMRuuY
	TPLdwzAbSR/OFL0bsFyzLVlhOWtfn6dLug8J+U/6LeYY2BTvF6Llp0dx5BgsrvdSI1nV0dbdSQwug
	QktlP4w/h32hcPcWTM9QTfRwxtKrQCYxE0DSfQB4gmyaTFiRDHv9/R5C0syKKNxg5fREV0G3CCDF7
	ICX+pn52MD0C7YqTaj3g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXoDX-00000002buQ-3hsQ;
	Sun, 29 Nov 2026 23:21:59 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXoDX-00000002bu7-1Re8
	for linux-arm-kernel@lists.infradead.org;
	Sun, 29 Nov 2026 23:21:59 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8707B60D35
	for <linux-arm-kernel@lists.infradead.org>; Sun, 29 Nov 2026 23:21:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EA4C71F0089C
	for <linux-arm-kernel@lists.infradead.org>; Sun, 29 Nov 2026 23:21:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795994518;
	bh=O+4El239IsJv9Sstfb1jBiBJ95s/FRc26qaOlf8TOpk=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=kZBO+hgFl64DFl4lYZzo2v1WYtcVIBcNTZHyWvOQMjv7addbcdsRkBj9kkDLuiXgY
	 uuZqPKy+O13tmqz2cVASflG3NAKV3TwrUgwuNrTl8LG10c4NiPGCQgB60noDTS/sF6
	 yehURCzTRKagKNH0M+3vgSqy8zo5TFBps+F0YogYTML4ooheUeDjobAmptrbkmBsi/
	 xfUdpvUacHgct7Ci3OqrGQ8zCyeYrSD8ABdNuPVGcXN9l8OBjNq4D9LQpBiCAhpjUR
	 S9tGi5hZQ06OL4K9l+qPwrto/rmzfXUpiy5I37sSXmwK7M/IuQG6t+a65fuMp3JmhR
	 JQri/hysVN1NA==
Received: by mail-lf1-f42.google.com with SMTP id 2adb3069b0e04-5c1a3374400so7942650e87.2
        for <linux-arm-kernel@lists.infradead.org>; Sun, 29 Nov 2026 15:21:57 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEfLjqoa+TTswsg33oedcCy4RoWwjRygKW4LaDUyQkSIzznlsK7u6mi8pCd43hdwL5HfLKBkhcOOb62fQNc4yy/@lists.infradead.org
X-Gm-Message-State: APuU4Z9TItHIsv82DH3hGTyGOoUXVy/mSdE8x6xq/HYilflI+qWwq59F
	PbNnoB6X+kqnetJSQS/AjlLLiTEMYp6WJ3q6m6ddNiw0y5yGvfYIh0E9nq1ydWS3aNNxKtM8piC
	V35tDWGJX7HRQkZskZVLzZb+qsSJXJ6U=
X-Received: by 2002:ac2:4c54:0:b0:5c1:4e18:39ca with SMTP id
 2adb3069b0e04-5c1bc7cf9a4mr8893066e87.21.1795994516748; Sun, 29 Nov 2026
 15:21:56 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261117-mt8163-pinctrl-v1-0-2cfd12206b17@protonmail.ch>
In-Reply-To: <20261117-mt8163-pinctrl-v1-0-2cfd12206b17@protonmail.ch>
From: Linus Walleij <linusw@kernel.org>
Date: Mon, 30 Nov 2026 00:21:42 +0100
X-Gmail-Original-Message-ID: <CAD++jL=zMrxi9GKPxvxOKjOgEO=bMLn6qUdABXnG5jNowiu56A@mail.gmail.com>
X-Gm-Features: Aa3M54rKipmwODXkG2eqJnb7PR3sgsBeen-4viaBsOyOw8DDeasb-NJh03P_c5s
Message-ID: <CAD++jL=zMrxi9GKPxvxOKjOgEO=bMLn6qUdABXnG5jNowiu56A@mail.gmail.com>
Subject: Re: [PATCH 0/2] pinctrl: mediatek: Add MT8163 support
To: bengris32@protonmail.ch
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Sean Wang <sean.wang@kernel.org>, 
	linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Nov 17, 2026 at 10:12=E2=80=AFPM Ben Grisdale via B4 Relay
<devnull+bengris32.protonmail.ch@kernel.org> wrote:

> This series adds device tree bindings and a pinctrl driver for the
> MediaTek MT8163 SoC.
>
> Signed-off-by: Ben Grisdale <bengris32@protonmail.ch>

No review for almost two weeks, and while I know people
are overloaded this needs time to sift in -next so patches
are applied because LGTM.

If people are unhappy the patches can be backed
out, and incremental fixes can be done in-tree.

Yours,
Linus Walleij

