Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21AAE606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 16:53:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Zc2g+vGv;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F2iCj3qr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=ule5IkgDm6xkF1d89X6lGkBiee8s7ejPCOGM+33FhWc=; b=Zc2g+vGv0I7rZw
	jK4j0DkXRnKyd7MxRCrhurASGUijc3nESqtJiqMEo9FgoEsrnx+DjDvyUKfr98GzHLri0Pwx04Ay9
	vd0rM6ulQwV1cLBfubLirdgIzdNst+y8v02LMRpSS80SSWHOqzTStGRybFUxF1cYq8atTr01vhv+u
	MbwkwqyYoPgdmfJC15K21dR/kwZBmEr2L1P/npKcjKrkVoeKJYr6iwIsqdnY9HXtYrlBsuSXB3Qyz
	x+6puYWPnpx/HDet+Ap/JYVT/TfJuiWUq0fcNgyz4DPkFxJewpK6S6AwSA+q5qgwsa/nikqsxvp18
	9Tmp8JZ/+QXLXTh7oqpQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYR6l-00000008nWW-11Kt;
	Tue, 01 Dec 2026 16:53:35 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYR6k-00000008nW4-0p9d
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 16:53:34 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 45AFB62605;
	Tue,  1 Dec 2026 16:53:33 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B1351F000C1;
	Tue,  1 Dec 2026 16:53:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796144012;
	bh=ule5IkgDm6xkF1d89X6lGkBiee8s7ejPCOGM+33FhWc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=F2iCj3qruyNjpKKeFHyivBKo10MPeOEO0rDksL0c0pLH3vA34QQbJAlUw9cnw8x8Z
	 +tAQZdL5SMVcMYdcTqabd283bhCGT/VEt58ldze/eKmG8w4oEas3jnpvV4AfZqWr9J
	 hKltHYuHqQJSr2tUBEwp9k3X1SVk/fvue4X7go8ccSbH2RT87uJkE6GN767AD43EI2
	 bZuZvwZL1rMONhoG6HmTCdmelqe10noA5/JrVx9qdLtbINL7WRfcDNXkL4YLMMuCky
	 hOzeFiAb8eTlWL8EQxuIdiHM8RrmMsUXSrEjhFhnTrDOBrkjRhDnOIQW62xUtSPm16
	 454yqsAx3T4Fg==
From: Sudeep Holla <sudeep.holla@kernel.org>
To: Sudeep Holla <sudeep.holla@kernel.org>,
	Cristian Marussi <cristian.marussi@arm.com>,
	Linus Walleij <linusw@kernel.org>,
	Peng Fan <peng.fan@nxp.com>,
	Oleksii Moisieiev <oleksii_moisieiev@epam.com>,
	Andy Shevchenko <andy@kernel.org>,
	Dhruva Gole <d-gole@ti.com>,
	Bartosz Golaszewski <brgl@kernel.org>,
	=?UTF-8?q?Cl=C3=A9ment=20Le=20Goffic?= <clegoffic@baylibre.com>
Cc: Sudeep Holla <sudeep.holla@arm.com>,
	arm-scmi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: Re: (subset) [PATCH v3 00/10] pinctrl: scmi: fixes and GPIO function support
Date: Tue,  1 Dec 2026 16:53:26 +0000
Message-ID: <179614363809.2688278.17056266633897922894.b4-ty@b4>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261123-clegoffic-pinctrl-scmi-gpio-v3-0-d61f039be008@baylibre.com>
References: <20261123-clegoffic-pinctrl-scmi-gpio-v3-0-d61f039be008@baylibre.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Sudeep Holla <sudeep.holla@arm.com>

On Mon, 23 Nov 2026 16:21:22 +0100, Clément Le Goffic wrote:
> Fixes first: a setting the platform reports off read as set, a drive
> strength in milliamperes that is not exact was truncated on get and
> could overflow on set, the protocol layer read past a
> PINCTRL_LIST_ASSOCIATIONS reply larger than its receive buffer, and the
> pins of pin-only functions were registered as groups. Then the drive
> strength conversion uses MICRO / MILLI.
> 
> [...]

Applied to sudeep.holla/linux (for-next/scmi-pinmux), thanks!

[03/10] firmware: arm_scmi: stop reading past PINCTRL_LIST_ASSOCIATIONS replies
        https://git.kernel.org/sudeep.holla/c/6dd481d5db0d
[04/10] firmware: arm_scmi: report the pin-only and GPIO flags of functions
        https://git.kernel.org/sudeep.holla/c/abe34cb926a0
[09/10] firmware: arm_scmi: add an operation to set the function of a single pin
        https://git.kernel.org/sudeep.holla/c/19d67bee3e11
-- 
Regards,
Sudeep


