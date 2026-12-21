Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5C45606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 22:51:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Ls6RjlWK;
	dkim=pass (2048-bit key) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=COA297d8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=43aMetjvu/Qopzu/5DBRBiGqSif3UiQMR1PX6EMG5x8=; b=Ls6RjlWK0DM6gu
	SofyTrIZRVv+o+HnjfhfAhUAMDqHJDZvTeFdqa9cMZY9JfPGOQ6OTFdNuzjY0y4mcWwdsNrurZVSk
	skTDHR29biHPQSXbAZGn66dylXbHM34NMptM+zxk9rs1rnjejMJkblh+GllgcjCZIcGWThhwjciEP
	DYi8VBz6oGQRifetAqvmDlkViCUQvliPLiZr1RRImn8BgANNkPEKMukeN8SeXdmgiEVlrfNe1pQ+R
	9T7ncGeLHK3K6i0TO/kK5gZlGXm2GRLcZAZu6BnoAs7Yoh+2ikQv1n1aXDaY0a4tQTGPdOWyaTrjq
	WaVbTDJFAIE1K/v3Rp0w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfmDm-00000009Jig-2XmT;
	Mon, 21 Dec 2026 22:51:10 +0000
Received: from mail-wr1-x432.google.com ([2a00:1450:4864:20::432])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfmDk-00000009Ji5-1dQe
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 22:51:09 +0000
Received: by mail-wr1-x432.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso55749f8f.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 14:51:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1797893466; x=1798498266; darn=lists.infradead.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=43aMetjvu/Qopzu/5DBRBiGqSif3UiQMR1PX6EMG5x8=;
        b=COA297d8uA/cRQlgU3rAHL/I/JsBUhyADsJkY8IgUJCf7pXCWoOntcbWnzmzc24Y1z
         s4ltOdPcHjJfDDdKqIKI52EZLxAmCUprKP+66hCtWqyIXtTx9psk5ysZg5SeZcjgA3YF
         FRzRPjyN2V0G9lwRrLM4RlylL4EFLhBC4ZjUoTu9gHn2r8XojG70vVJPcul9vcQJwTtK
         dyHfZLfLwC9rzHaBkqyJnzPIJboiaxXJ3p5wriXv/5oMAMTufrGiZxh3fq5/e0TXJ0Ko
         js1OrVR4UrbwOubTWdzUrSIbr19AC3FoBf+ych9bOmf+d8oFelfxUkS7sILpYUe3U9OU
         F3hA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797893466; x=1798498266;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=43aMetjvu/Qopzu/5DBRBiGqSif3UiQMR1PX6EMG5x8=;
        b=JX7WOEp97vyYZGTg8XlSC6HFmqdkoFsNUwz1O+CGio0WFhrTVTxPlmxBzGUZO7BzeJ
         fRI/v67PsnAI3aJELL8AFCpmTvwk0H6cNjiXzqyEmWMtzsMtZrn7pDE2pts0uuGtr0pS
         kF9AyxV0ug6+Eh7asnbQz6b+IvadUAY0+y/9rS0uPV/LjWuJg9QkZeaI1+2ZDZ4Lg6lY
         75+eoWDqCeAoI+3J4bcHA+gsrac4Qr5o2we9X7UbOuI3P8aoUkKw6vZ0Up6xsxXWtJV4
         JwxNMnxxGxfJTmpDLkkOdILfdh2gOCONL6rwr8H0vN9mJz1DD0w7D5YSAsOoAqCRcQBr
         PewQ==
X-Forwarded-Encrypted: i=1; AL+hErFfYEkEGCdQf2nxnhzOdWPBpGtis4hlRJlrbUIc+UMibsdRJf4lV+MIcryGM8Z/Sqbs6SwD8C3SOs4cIDe010N+@lists.infradead.org
X-Gm-Message-State: AB4q+uE0tMyiC9i4+qKh3q4UNO9uHyM9kfHZAVX0xNNQq42CSdxcM/am
	zcXFc1otI5toIFFK5iDe+m4x1Dr4k8WoTbEtlpv7ADAYJRT+mWeq8FWVmbEN1c7o63M=
X-Gm-Gg: AZFdTZdpebcdsVKgG0LHeY47B52nKRBhWD82OaYNZUDZRpCR2duFLYV1rdoiCxot4Sb
	He6p74AbaPnKITu0kdyyY/oKyCcwBwTiT8BI2qY0Vqsrooxr1sOx2CKs3AIeQf77U7wS5iIVe5v
	if89szLzYG6mR1hw7C7FSzOYg7z6CwihwDhdx0tYMpOaYMD/Bj842nt6gG+NGuTGiRsEcf/5bTm
	bSIvDL1vYR4ypiqepOQnhA5vgr0iAGrP7UdAwDyJNwFadA9Nh2dlXB+YjqEf6Rhkt3z9l9bQ3o1
	ZaNV4Enh7bMMIBxUaqDqAN/ljSt5nWAquBHPv4NYlN6ls8i/eWlQ5IIesAN+f4N+zOQplOswOUh
	afrjSmyPSZ9sqvZY8m9MSSAToC00aLCfVPP5F2Nf2WLSAqWZZojSz4E73g9/o4RpUzqCj5oV0Ff
	3M0U7b1EadkHDLEuADq7oCjXd+8tw5NGQlSGONKydUYy06KczjYxn0IHDE5jJNcopitMKb761yy
	O3xNhoUjxvBCRbeKaAuhoK7PEU2FCmncGCbafOFlW25py0mQkACucUXnccLOh+TqaJYpPxHtkwY
	Qf6Rl9XNQGvtJYCBdLiHeM7aUeYNcz7ulhwfc/Vx7Q3NN1YV6gXnkrI0siodChtFG7bKDBgrzT8
	4wsFzw1NY6+HNT3g=
X-Received: by 2002:a05:6000:41c4:b0:4ed:781b:658a with SMTP id ffacd0b85a97d-4effbcc016amr238675f8f.17.1797893466177;
        Mon, 21 Dec 2026 14:51:06 -0800 (PST)
Received: from white-mocha.local ([2a01:599:840:8f3d:afac:ae99:bc64:4585])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efc12e8f12sm12087928f8f.37.2026.12.21.14.51.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 14:51:05 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH 2/3] ARM: dts: aspeed: jncrp: Enable video engine and
 USB virtual hub
From: Tan Siewert <tan.siewert@9elements.com>
To: Dawid Glazik <dawid.glazik@linux.intel.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Joel Stanley <joel@jms.id.au>, 
 Andrew Jeffery <andrew@codeconstruct.com.au>, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-aspeed@lists.ozlabs.org, 
 linux-kernel@vger.kernel.org, maciej.lawniczak@intel.com, 
 Tan Siewert <tan.siewert@9elements.com>
In-Reply-To: <81e0bb10a1db226ab0b0f08d24c249b8ed14835c.1797890769.git.dawid.glazik@linux.intel.com>
References: <cover.1797890769.git.dawid.glazik@linux.intel.com>
 <81e0bb10a1db226ab0b0f08d24c249b8ed14835c.1797890769.git.dawid.glazik@linux.intel.com>
Date: Mon, 21 Dec 2026 23:50:53 +0100
Message-Id: <179789345360.504257.3190608037502649634.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797893455; l=320;
 i=tan.siewert@9elements.com; s=20260527; h=from:subject:message-id;
 bh=39SU0qHRdhW0h/lFf0PWn6EdDeOGJcYR39SE98p/hB8=;
 b=RZAaGBcw61ikmVCgdjsKkHNQwNdZQ4ABMX8ExUzlliV4jVUeu8JzRWrijxCtBoYT1EI+wr2hA
 77rZEOHG78uBZLMIogIexYumxzhz6C2fVVORDCeyq8rKjXeFVbOlcT4
X-Developer-Key: i=tan.siewert@9elements.com; a=ed25519;
 pk=ORQd/zQf+LsAvJGXP1CjQwVO6t6iEOGq/eGUsmRVTG4=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_145108_447389_C1F98C82 
X-CRM114-Status: UNSURE (   6.53  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-15.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 21 Dec 2026 23:09:27 +0100, Dawid Glazik <dawid.glazik@linux.intel.com> wrote:
> Reserve 32 MiB of CMA memory for the video engine and enable the video
> engine and the USB virtual hub, used for KVM over IP.

Acked-by: Tan Siewert <tan.siewert@9elements.com>

-- 
Tan Siewert <tan.siewert@9elements.com>

