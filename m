Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF12B606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 14:20:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mVAzHMCL;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=lWQ28jsg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:Date:References:In-Reply-To:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=NDWX1PKKY4Vz07QPLPhZKdYozyVoGpwSY0vMC6Uzmz8=; b=mVAzHMCL/rAEXh
	a/3xZtfsNJmu1BQ6AeN73UIvPQ2xtmre0Q/YoXmphXbOnUPCDgMzvIMHviiQ21UTMozke2BRmRIvC
	ZIYQXX/ITWrS9PxNfAIpxJRTkjRF0M8DAaxdQIGogoTv10/8rJykv69xFB6YMUlAHBeknHKDRnDTX
	+bfu/9rl1mtYuyms8TMqmpLXoLjfWzR7v8P+6GSsDn5nbpje6PPjg2cuZPieARbaVRl+5EtvFP3+H
	sNzx15V9iQiiHTzipOkFLQl4ftZk4ZM862e393Dix2MSUvv5R1xDMGxCJh6qorn5nXVRHiXbmDOw5
	HlxgUrVaG0K0DlmM3llw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgjg9-0000000FH0z-1lnd;
	Thu, 24 Dec 2026 14:20:25 +0000
Received: from smtpout-04.galae.net ([185.171.202.116])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgjg2-0000000FGyU-41Zt;
	Thu, 24 Dec 2026 14:20:24 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 12F0EC0D61A;
	Thu, 24 Dec 2026 14:20:15 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id CCE91604ED;
	Thu, 24 Dec 2026 14:20:15 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id B5052102F1ED1;
	Thu, 24 Dec 2026 15:20:10 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1798122014; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=NDWX1PKKY4Vz07QPLPhZKdYozyVoGpwSY0vMC6Uzmz8=;
	b=lWQ28jsg7NrZYOtyGblI8UzDnJhcR9FWSi4wonWRCI8sKeqJXOk368zVYzFexdak14uXGn
	KCF8eEsJIjoLC+YNBFCb7CbihC13MVBim4j1DskRfPh21gTpfpYnhwqjA6caeH3lgVGd4X
	WoSGkVi46LloZHuVmACuWBwKruCehaD46OOdGCl/1iGuSHpdLWZ8xWK2vQphmhtHPzTZeT
	EQ/mfYimCHMsKTd36Q8DJtkmoDvyg59EJEUqr+FOX/5rjTzNV82dS3r+rf5gKT+Anlczbp
	eVoYciiM1XuNJiM07Kpn0fmVW5SNWRVCuBhvyOo8aK1V4AbXOM7ytK0dvY9RLQ==
From: Miquel Raynal <miquel.raynal@bootlin.com>
To: Jerome Brunet <jbrunet@baylibre.com>
Cc: Stephen Boyd <sboyd@kernel.org>,  Brian Masney <bmasney+clk@redhat.com>,
  Jerome Brunet <jbrunet+clk@baylibre.com>,  James Hogan
 <jhogan@kernel.org>,  Mike Turquette <mturquette@linaro.org>,  Michael
 Turquette <mturquette@baylibre.com>,  Krzysztof Kozlowski
 <krzk@kernel.org>,  Marek Szyprowski <m.szyprowski@samsung.com>,  Ulf
 Hansson <ulfh@kernel.org>,  Sergio Paracuellos
 <sergio.paracuellos@gmail.com>,  Heiko Stuebner <heiko@sntech.de>,  Neil
 Armstrong <neil.armstrong@linaro.org>,  Kevin Hilman
 <khilman@baylibre.com>,  Martin Blumenstingl
 <martin.blumenstingl@googlemail.com>,  Jonathan Corbet <corbet@lwn.net>,
  Shuah Khan <skhan@linuxfoundation.org>,  Randy Dunlap
 <rdunlap@infradead.org>,  Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
  linux-clk@vger.kernel.org,  linux-kernel@vger.kernel.org,  Stephen Boyd
 <sboyd@codeaurora.org>,  linux-arm-kernel@lists.infradead.org,
  linux-rockchip@lists.infradead.org,  linux-amlogic@lists.infradead.org,
  linux-doc@vger.kernel.org
Subject: Re: [PATCH 3/9] clk: use __clk_set_parent() to switch parents in
 clk_change_rate()
In-Reply-To: <20261218-clk-ccf-range-fixups-v1-3-3c515a04a7f4@baylibre.com>
	(Jerome Brunet's message of "Fri, 18 Dec 2026 20:05:09 +0100")
References: <20261218-clk-ccf-range-fixups-v1-0-3c515a04a7f4@baylibre.com>
	<20261218-clk-ccf-range-fixups-v1-3-3c515a04a7f4@baylibre.com>
User-Agent: mu4e 1.12.12; emacs 30.2
Date: Thu, 24 Dec 2026 15:20:10 +0100
Message-ID: <875wwi4v6t.fsf@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_062019_138345_A1E8B692 
X-CRM114-Status: GOOD (  10.88  )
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
X-Spam-Status: No, score=-12.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 18/12/2026 at 20:05:09 +01, Jerome Brunet <jbrunet@baylibre.com> wrote:

> clk_change_rate() has its own copy of the parent switch sequence of
> __clk_set_parent(). This copy has no error handling. If the hardware
> refuses the switch, the framework continues as if the clock has the new
> parent.
>
> Use __clk_set_parent() in clk_change_rate(). When the clock has
> set_rate_and_parent(), __clk_set_parent() can now program the rate
> together with the parent.
>
> If the hardware refuses the switch, the clock tree now keeps the old
> parent, as the hardware does. clk_change_rate() still does not report
> the error.
>
> Fixes: 3fa2252b7a78 ("clk: Add set_rate_and_parent() op")
> Signed-off-by: Jerome Brunet <jbrunet@baylibre.com>

Reviewed-by: Miquel Raynal <miquel.raynal@bootlin.com>

I don't know if you intend to prevent these fixes to be backported or
not? If that's the case I would recommend to explicitly tell it with a
 Cc: stable-no-autosel tag (I don't remember the exact line for
 that). If you however do intend to see them backported, an explicit tag
 might be relevant.

Cheers,
Miqu=C3=A8l

