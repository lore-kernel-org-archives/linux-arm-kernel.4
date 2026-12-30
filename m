Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D403606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 15:41:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KninGa0h;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jb9e9dIM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=; b=KninGa0h4Fk2szKNwfay+6/EUU
	fvJH5dQHl/9ZsR3PxTHlG61I8m4DHDcqumYlKG+YwavDor7hGhJtELkhiwcKcWX67LdsWFz6vkijZ
	VvE8AF37X0cSKKdagYteQFD9/yl/huKlnjY9qLhwkz8F26tvii/Ct+3tpavDi6guDTGwuPZro7lB6
	mBbD5mkXHMCUVTpogQkHnsg/uislZdUmvNS8fC6DUjSM3yYVhtbxtElWcFViU37xXFT6BesQ7mPU2
	doWOOEtXPaoZ5wVHgMfvdSbjHpwGT7utW/2e9SOtEBqOKFhA8ZbC8NNjAPd7yG12Qw2/VuTAOFdAy
	XsUeiOAQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xivnk-00000005zYr-3yNK;
	Wed, 30 Dec 2026 15:41:20 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xivnj-00000005zYZ-3IBz;
	Wed, 30 Dec 2026 15:41:19 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5205D40275;
	Wed, 30 Dec 2026 15:41:19 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D0F01F000DB;
	Wed, 30 Dec 2026 15:41:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798645279;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jb9e9dIM5sONlJ3Bmsfx3zFye/9xmUAjd6kLhqkBO54zbvbgwpz4cHebm7i4PyhkQ
	 hJlClmlvWWsQGyBNppPBEG2mNPdesAVbGwKyuXESsZo1ExmNE2vYfbpxaw6FcbAvOZ
	 YikMkuAdSBAIUdzeQ3G6xvABK2zX/Xk9lzQYJPf37L3XwPSQLWnKYgmarlxHSBtDB+
	 tpyQu6Bw8lv8i3YEPWRw0xVF7zOyLKN2f2XBmioeCInzk39xpjf19EiZWxjRa2gIUf
	 Sr4ZuKdHm5V/s8Kh+UIf2pBS3DSlrhyo9NuFER6sWruKaRGhGSiMGj4s9EioA80Q+U
	 NN8s+3LHrS07Q==
From: netdev-bot+sinfo@kernel.org
To: Yuansheng Yang <0xbeac@gmail.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Andreas =?utf-8?q?F=C3=A4rber?= <afaerber@suse.de>,
 Manivannan Sadhasivam <mani@kernel.org>,
 Cristian Ciocaltea <cristian.ciocaltea@gmail.com>, netdev@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-actions@lists.infradead.org,
 stable@vger.kernel.org
Subject: Re: [PATCH net] net: ethernet: actions: fix remove drvdata and teardown order
Date: Wed, 30 Dec 2026 15:41:18 +0000
Message-ID: <179864527800.3287.1547228444116096768@kernel.org>
In-Reply-To: <20261230153421.1756984-1-0xbeac@gmail.com>
References: <20261230153421.1756984-1-0xbeac@gmail.com>
Auto-Submitted: auto-generated
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-7.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi!

This is an automated message. This series looks like a fix, but its
commit messages seem to be missing some information:

 - How the issue was discovered, e.g. hit in production, hit during
   development, syzbot report, manual code inspection, LLM or static
   analysis tool scan.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.

