Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11A62606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 12 Dec 2026 01:34:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=05B8ZYbL;
	dkim=pass (2048-bit key) header.d=debian.org header.i=@debian.org header.a=rsa-sha256 header.s=smtpauto.stravinsky header.b=Y7aq5abw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-ID:References:
	In-Reply-To:Subject:Cc:To:From:Date:Reply-To:MIME-Version:Content-Type:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=cfHGLIXH1MJq7iVzIDWCh7guAEHaHCKeQ+VvsNLYTH4=; b=05B8ZYbLq3IqSh9bWL/eJF9dod
	fJPQx8zbnkROOnwbjIpQzaZn8QE/KelFMlbhfbMmPN5ggy9uVR2oRyC6kPOWOxWRAHnOrAWUNU0ta
	QElwVgHYgUxY10IRuTgaA38392au5L4IQWRWQ6GWmbWCoIgrsnVBdwNkKCqUxBI0osCvTEJncMQO2
	BVL6OWq0Ol8lNm6R0/Z8iRqgP7ve4ZuN/LH98aRK59Zxvgx9VBVIZfL6zTg16InCdjmA5d2OWn2cN
	dSrZi0kGFW6YSyHHgPVFC0ZRFDr6tJ8+rrLROiOsx5XGHikBW5/px3spWHMWLFxJ+hbbYY6H0uxS6
	2oxq52ow==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcC0K-00000002J3O-1Y4T;
	Sat, 12 Dec 2026 01:34:28 +0000
Received: from stravinsky.debian.org ([2001:41b8:202:deb::311:108])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcC0H-00000002J2d-1Zyy
	for linux-arm-kernel@lists.infradead.org;
	Sat, 12 Dec 2026 01:34:26 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=debian.org;
	s=smtpauto.stravinsky; h=X-Debian-User:Message-ID:References:In-Reply-To:
	Subject:Cc:To:From:Date:Reply-To:MIME-Version:Content-Type:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=cfHGLIXH1MJq7iVzIDWCh7guAEHaHCKeQ+VvsNLYTH4=; b=Y7aq5abwkUfT44mpxuLbw031ly
	RP4cEsh9ZHnNOZFABA0hZiyuAmx2JEziFsI+JjLz5UsxwZM5Qcbz4hOYoCV2waEb03RPGkse3HpyB
	2Rb0HlcsTBUZm28KFXHHvqnxYd8mPiah2Nv8na9dEU2uUc76KLPT0nku21b6ZCVvlZWFBKSc2+5VE
	MQ8T2iI+vjZyAhf6goNsRtvAvBgwvXRR0CAO/cvSGh7CoPPADIz4Q9mnzYwomIY8Zyef6T4KQ81MQ
	y17sYWNxJzXdVMnxPpC4wB3kMk5WD/Ti9oCn+hWjnYM1wP1OHPGjcMne7FsDb4FbElnIG5uUI4Yx0
	HfotVfPg==;
Received: from authenticated-user
	by stravinsky.debian.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__RSA_PSS_RSAE_SHA256__AES_256_GCM:256)
	(Exim 4.96)
	(envelope-from <emfox@debian.org>)
	id 1xcC03-001kXW-02;
	Sat, 12 Dec 2026 01:34:11 +0000
Date: Sat, 12 Dec 2026 09:34:03 +0800
From: Emfox Zhou <emfox@debian.org>
To: Daniel Palmer <daniel@thingy.jp>
Cc: Conor Dooley <conor@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Romain Perier <romain.perier@gmail.com>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-clk@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] dt-bindings: clock: add the MStar M7642 eMMC PLL
In-Reply-To: <CAFr9PXnXe0JD1O2gu3TUWSZD630ue2dKNKk7c6Ts=S-34w_uVg@mail.gmail.com>
References: <20261210082710.7-1-emfox@debian.org> <20261210082710.7-2-emfox@debian.org> <20261210-aviation-catcall-6e911dcccdd3@spud> <CAFr9PXnXe0JD1O2gu3TUWSZD630ue2dKNKk7c6Ts=S-34w_uVg@mail.gmail.com>
Message-ID: <1797039226.emfox@debian.org>
X-Debian-User: emfox
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_173425_414960_5E1FDD3C 
X-CRM114-Status: UNSURE (   5.76  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -4.4 (----)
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
X-Archived-By: <archiver.kernel.org>

Hi Daniel,

Thanks, that is a useful pointer. The sigmastar DTS in your WIP tree show
the power/gate/mux/clock split much more clearly than what I had guessed
from the registers alone.

But I cannot hack on it for some days, though: I bricked my TV by
accidentally spamming writes to MBOOT, so I have to open the TV up and
recover it first before I can test anything.

Once it boots again I will rework the PLL node along those lines (power
bit, gate, output mux, then the clock), split the gate register out as
Conor suggested, and resend.

Emfox

