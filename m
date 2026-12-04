Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 702D0606A6A0
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 10:34:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZNeKn1w4;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Guoix2Lx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=mKI4TBpX8agAC1wddFaLahwCvih282+YzK7SGW5i3WU=; b=ZNeKn1w4grh/rJ
	vhbO4uohwGLzwg8J/YLjHAmiOCHffXGsTlE38OJD9zTr6y085zsZQas8n73wrBMqXg+wpgsDaG4ih
	th+cF9so4IzE7BgAASazsCzq/CWibJDaDEWHtaLO9HUYFmN8rqtRdBSY1ExFnnn0ezEhFnu1FhACZ
	/9Jpr3enHsYDw7MoWPF55ugFgaTKjW2lw+UiLeBgPtNKbX3rlOGXtXyxogAnDy6oARVuPhPJEgag+
	oaH+TKJ34Ved22dIuOwpZBXJpTXIsZ9vT0hfiPWGvOpDbpl1+B/u0+J8hmkhac/bZNvJnRZNDBucw
	YbpfGKVEVE1bJDljwSTA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZQcC-0000000HZwQ-3FbJ;
	Fri, 04 Dec 2026 10:34:08 +0000
Received: from mail-dy1-x1335.google.com ([2607:f8b0:4864:20::1335])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZQcA-0000000HZvF-3Lhw
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 10:34:08 +0000
Received: by mail-dy1-x1335.google.com with SMTP id 5a478bee46e88-386bd881d39so1401006eec.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 02:34:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796380445; x=1796985245; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mKI4TBpX8agAC1wddFaLahwCvih282+YzK7SGW5i3WU=;
        b=Guoix2LxX9FQjDkHi302XO6lHJN2W679+UnHvEgLzPV4fnZAif+4IDR/sIIsJz1XiC
         ZJyQQxb7psBj/VNT0vrxIpsZr6PzVRHAigM9NheZTY2/QrWd05mlQWN4aZvtS3k1d+VZ
         GhDUnWPvHbFx9S2qFFQXuUZzGCbju0oiy11NVsGIJEFm1EtdvoBeKQBY0eqkwF8QAhgO
         WhjS/o78cjm5CH6EaWy3s2zmMskzTkw2oSaGGtZeGnim1txIz5N+E7MWDB/W0GQNb7tQ
         gVnQf9Bjm7sqOTSKQDKBDiAaKcFNRqqvIXZxI1lbMtLbQhq8Git703XI5pM+M+fWKVCw
         oHPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796380445; x=1796985245;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mKI4TBpX8agAC1wddFaLahwCvih282+YzK7SGW5i3WU=;
        b=Ga56G2sJbAERqRL/D++d80iLiH7OaeeipIRdf/IF/2OU68Q6JwrRh+Vh1WICcWmjP5
         vPYSquLfxkl2/vS1hJW2t6hsNXe4U2D1Xr+lOGaKtYKtxngv/5P67d9aMstb2vGc2aHQ
         XV/vU3ngHWU2YRw06QYysqz7UwAbcUZgxhJxcIOH09h/nLKyauxQGVTtpJHCQV239VQO
         WbfQqWsuyRe9NXGZDyIMgDGWvf962QKlfIL6J4B8PYJYXEjjnuvnCFW24Nct+Z+c2Jhi
         zlfGKrtCcu31e39JYHhOy7E0P/uMydDkfDeSaB+VAHQ1T6SW4zFeamsVkZzk6/SS89zu
         qhxQ==
X-Forwarded-Encrypted: i=1; AL+hErFlpgJN2Urp2MUcPL7guGVvOM0FzzaoueuF2nP8cB9vt8Kf7BdIUk9GSblwdpT6tHfer/u39dGoXYBph/4Nbakk@lists.infradead.org
X-Gm-Message-State: APuU4Z+KOZsuEomYTzpaBTO8yDZH4pFHSko6y0KMzIYrtM9a6h2rU26U
	P0PqVRIzaEDOQqGkZ8WL04WSZQ6fa83XDSkMK4t9BTb8fqIqsmVzpC1u
X-Gm-Gg: AZFdTZfiND/I1qNWZekP2wRHBB54lyJ1CyJ1dz/cafi9pGEuRHZuctDAGOcANNklfoH
	ColK4BMlXRO6STJ+IY9F6JGZengV11k+DAinuG3yaQ9y6ZUJPItaxIj78XfpEeqjN+3/SBiUdge
	hqMC2rJw+JmwiRm7pS3Q+KJywn/YATiGT2oWWTaXciyKeUxpciq2U1982izcV4+u7iI1sRbrRff
	vqIi5i5dPGwgklUMLjYoa9RE2GG845s+pnifU22KOwAY9EHvPPPcBTM6OmPJGdPzEnyjdQE+oYa
	XjokuUYb/oO6vh14+KRFXaMGwzouqMYsXkAuQmoUjwnVazjFJqXVADzZ+GmSF3rADuxcLykiZKq
	TZd07ecorw20SAHQ59yPRm56NWCD9PsTzthd8FilU8eJ9HeshMliCDG5UY8Zj56vpr0TBwvOl3n
	HLzw3mpKjfnQCAd2Ko3/seQwkSk0oStkqj2Ayy+6kko1b/Yep60ki5llCmlHyofBx7UGT5kuE02
	sR5BlxSTPdqFaXXUbqV8JSGhivvp9n7XcoM8ZcXngZB06EGl3fDeXFBCwj+jLL0gpbFB5ZyUATy
	PuL+fRLrX1aBxjqgq50olP2xlQe1mXKgHerRDkD6W60XZnuP5LECo9TwkS1ST+INxVyppstP8GA
	wExbTiXdK5En6yT/HXKeSytVHq0LwTPmWz1ab/SlgeGWhP9d8
X-Received: by 2002:a05:7301:4717:b0:387:7d6:a91e with SMTP id 5a478bee46e88-387520d06e3mr1576082eec.6.1796380445317;
        Fri, 04 Dec 2026 02:34:05 -0800 (PST)
Received: from localhost.localdomain ([2804:1b2:aa42:d9ac:8d94:d81a:c8e8:49d9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875220c35asm6995265eec.22.2026.12.04.02.33.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:34:04 -0800 (PST)
From: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
To: Enzo Adriano <enzo.adriano.code@gmail.com>
Cc: andre.przywara@arm.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	wens@kernel.org,
	jernej.skrabec@gmail.com,
	samuel@sholland.org,
	Maxime Ripard <mripard@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Junhui Liu <junhui.liu@pigmoral.tech>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Pablo Mazzini <pmazzini@gmail.com>,
	Alexander Sverdlin <alex@sverdlin.org>,
	Jun Yan <jerrysteve1101@gmail.com>,
	Lukas Schmid <lukas.schmid@netcube.li>,
	Cristian Filipescu <filipescu.cristian@gmail.com>,
	Norman Herms <dockseed@proton.me>,
	Daniel Golle <daniel@makrotopia.org>,
	Alastair D'Silva <alastair@d-silva.org>
Subject: Re: [PATCH v7 4/5] arm64: dts: allwinner: add Radxa Cubie A7Z board
Date: Fri,  4 Dec 2026 07:33:42 -0300
Message-ID: <20261204103348.59056-1-vinicius.eduardo.pedrosa@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203-a733-cubie-a7s-dt-v7-4@gmail.com>
References: <20261203-a733-cubie-a7s-dt-v7-0@gmail.com> <20261203-a733-cubie-a7s-dt-v7-4@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_023406_839333_F629DB2F 
X-CRM114-Status: UNSURE (   9.93  )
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Enzo,

On Thu, 3 Dec 2026 11:31:25 -0500, Enzo Adriano <enzo.adriano.code@gmail.com> wrote:
> - Drop regulator-always-on from the fixed regulators and SWOUT2, add
>   the PF6 comment, use interrupts-extended and drop unused labels.

I booted the v7 A7Z DTB on my Cubie A7Z v1.11. The five patches applied
on sunxi/for-next e100b2aed274 and the DTB built with W=1 without
warnings.

The kernel was my lab one, v7.4-rc1 plus some of the A733
prerequisites and the EINT-mux fix, not the full dependency list from
the cover. The DTB also had a local 16 MiB BL31 reservation that isn't
in the patch.

- 8 CPUs up, AXP318W detected.
- PMU counting and overflow interrupts work on both core types: 200
  interrupts on A55 CPU0 and 276 on A76 CPU6.
- mmc0 at 50 MHz, 3.3 V, 4-bit. The partition sha256 matches my lab
  reference.
- SWOUT2 stays on through its consumers without always-on, and the
  unused rails get disabled in the regulator cleanup.
- The heartbeat LED blinks.

dtbs_check is clean with the bindings from AXP318W v9 3/5, IRQ-bank v4
2/3 and my UART v3 applied. I didn't repeat card hotplug or SD 1.8 V
switching on this version.

Tested-by: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>

Thanks,
Vinicius

