Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 297D1606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 11:58:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lJJMmAEJ;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iymyeO+/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:Subject:References:In-Reply-To:Message-Id:Cc:To:From:Date:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=phNN/sHbR3D789VpHzUdVKV8wzNybz1aQhIxUb+adV4=; b=lJJMmAEJ13P5KB
	SFaCzaM938uZdIpNeVro51RzIy63wxi7WnGv11xA30WiSC3FyJUGXZ5fmiTsJmEcZkH9YhqoH/T0E
	8xfAVqZ7cXgEGbojqtBdgfj76S6GrhsJnmk2A+MUPwzitRGXtoBrwVVr8CNFNbeR7KKDX55K2SNA2
	SwQIue6+MGkr06bjAP2WNwtHF9MDTjk86wQboZqXFnnPwZBtZt4E+Qw/PUEp0VdKBVag95VsVjhEI
	qjsaNL2zJ021LIppbenb2c/9R7Wak6mYXpeJFjk01CwaMjjrLM8LoVfP/zD4dgFQtOz28SMaDVGZN
	HjNCSJQGENoiFdt9jCBw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbzGv-00000000cQX-2y1k;
	Fri, 11 Dec 2026 11:58:45 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbzGu-00000000cQB-1T7Q
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 11:58:44 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6F7B461F2B
	for <linux-arm-kernel@lists.infradead.org>; Fri, 11 Dec 2026 11:58:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5C9741F00A06;
	Fri, 11 Dec 2026 11:58:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796990323;
	bh=phNN/sHbR3D789VpHzUdVKV8wzNybz1aQhIxUb+adV4=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=iymyeO+/zI5Bm87mLpsLH137ZU8FEm21ahP+Nr8U914xNWdKg13e2rIh8HjeO5gAT
	 TwgziAuPQa1zm+If0Jpuiw704V/jNQNwWUwMyBqu1VR/O+69UVv+4UtrB52ljQoTJj
	 L1sZnGosFz1eRYg/GPvbNwKz/9zUtfrxXm5aLlCuNDjrCcEwXYv9p4i3KHPh2wgSF6
	 hjS4BoFbxJALXMSSh6MA8ifn2Ch7LGlqdcTpKAd/aZMNFKPcVKp2GelNi4osFyUSkS
	 ccDo4I673Mb28AFJsh21yjKIRApRSDvyvDX7yI5QN4dMtBh56rcthx2W7P1knSPB1M
	 OPcoXK6QXopNQ==
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfauth.ams.internal (Postfix) with ESMTP id 9CE62198003A;
	Fri, 11 Dec 2026 06:58:40 -0500 (EST)
Received: from ams-imap-03 ([10.64.2.23])
  by ams-compute-02.internal (MEProxy); Fri, 11 Dec 2026 06:58:40 -0500
X-ME-Sender: <xms:buUbazNoXzvYV7okugK-r0-2riYbrOXlWaqgvmd64zDuAQdhIIiqgQ>
    <xme:buUba4wD0CNBg9JSVh3fu3F1-dsl0eH-keiNFvQGURnNtBlRyWHeHnZ-aJPJDVqlj
    UEjU6oF-WbEM_yrraNY8hWr_6Y44fEguyffzdk01etdJbfKYWwkpCCCIQ>
X-ME-Proxy-Cause: dmFkZTGHy4+uYmC7XKLifGaSSVuFo0PBGjui5gfO1y9z/MRgUNVGOCok+QLlNbU+Wvcea7
    r6JHBMarCibCg791ki1RQhgcnBbZnKB8f773gRJN2xqnj+HxBMcZg3F981oU6twLRu7d4n
    4qZepvfh+m2f3OuCB5eBaOUmiRI/nn6WcVeRq5Rud8Pk2QEz0Lwh2C6+b3xyMRxsfyK+jz
    wmy4D0sLeCpYGOF0wi7iSZo5nUTu3adOd9iP/67wi+IwCzUizaM/Z4aObrpOnnWDc2icjk
    MbAoNgGYHbHsxsvkdvuxESCZx+sgcUHwtfOHtPpc1PaLwUaHXrK8RPWu+QUyZaLeC/22rz
    Smu8pLl1Io1yR4EbLCpbBGHEV80+mB9pLBYWWQUmQNRH7+qflOh4UBgPOfFQJwj8ssfj61
    9SEjyTtkfZWAFvbFMiI//Um2Rcnkzxl/a0tPAYsmRC9ORojb4dEoZvE6yRJoShuXRVl+LQ
    Yxs5DzXyGVJeNbFrW1SmNH2yDMYRD7mHgNoq7NwegHTDAZnr8eVw/7ejlK2VsGQDL2B7dp
    0yCUFWSIcNgpXCgAYj6gXwWYUjMg6S4bbj1C6/e3KITafQtWOqb4CPXfAPf80vH9QhFc8G
    VKCGcRvZb0wwcqZ10928wZUXntlOLjj10+Uk0u5I9/1udRtUuHwMwIlPra5A
X-ME-Proxy: <xmx:cOUba8j2HKFmoJcQZjU-MmYE5lKYWZd9vWewU99tA46QwhMwV80CBw>
    <xmx:cOUba_DgVQRNS8kLrp4fASBvOI-EU-ELnkDfmtWMg1u227dFB1sXIw>
    <xmx:cOUba6v0Jqa4axx92Rgq4a69vUi6lHD6pCtrHaG65GYY4pmr45d8QA>
    <xmx:cOUba7fMw3YOucF2f6ocVWh4wJsf-a078sZeXWNXbZRF6f0TgvGgAw>
    <xmx:cOUba3_kwWgKo_fJ4Zza2yS_yRZfpacnKrea8SqCOide1c306npmStyI>
Feedback-ID: i36794607:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id BFE4832A009C; Fri, 11 Dec 2026 06:58:38 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-ThreadId: AUIkUAVUUfjN
Date: Fri, 11 Dec 2026 12:58:18 +0100
From: "Arnd Bergmann" <arnd@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: kvmarm@lists.linux.dev, kvm@vger.kernel.org,
 "Oliver Upton" <oupton@kernel.org>, "Marc Zyngier" <maz@kernel.org>,
 "Catalin Marinas" <catalin.marinas@arm.com>,
 linux-arm-kernel@lists.infradead.org
Message-Id: <1eb650ca-8981-4dff-88b2-7f44798c5064@app.fastmail.com>
In-Reply-To: <sashiko-outbox-261386@kernel.org>
References: <20261210145406.2786343-1-arnd@kernel.org>
 <20261210145406.2786343-5-arnd@kernel.org> <sashiko-outbox-261386@kernel.org>
Subject: Re: [PATCH v4 4/4] kselftest/arm64: Add HWCAP test for FEAT_LS64_ACCDATA
Content-Type: text/plain
Content-Transfer-Encoding: 7bit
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

On Thu, Dec 10, 2026, at 16:06, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
>
> [Severity: Medium]
>
> arm64_elf_hwcaps[] in arch/arm64/kernel/cpufeature.c exposes
> HWCAP3_LS64_ACCDATA unconditionally when the CPU has FEAT_LS64_ACCDATA.  On
> the st64bv0 trap, do_el0_other() checks system_supports_ls64_accdata() and
> injects SIGILL instead of SIGBUS when CONFIG_ARM64_LS64_ACCDATA=n.
>
> Because CONFIG_ARM64_LS64_ACCDATA depends on CONFIG_IOMMU_SVA, it is off in
> both arm64 defconfig and tools/testing/selftests/arm64/config, so this test
> will fail by default on any FEAT_LS64_ACCDATA-capable CPU or emulator.
>
> Either gate HWCAP3_LS64_ACCDATA on CONFIG_ARM64_LS64_ACCDATA (and enable it
> in tools/testing/selftests/arm64/config), or check
> cpus_have_final_cap(ARM64_HAS_LS64_ACCDATA) in do_el0_other() when deciding
> between SIGBUS and SIGILL.

I fixed the hwcap now as I thought I had already.

     Arnd

