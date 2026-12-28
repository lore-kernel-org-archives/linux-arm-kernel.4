Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 549EA606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 28 Dec 2026 11:13:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kAty1dAu;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yul2m1vx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=94lUN8bDDtuBa6EcsSilS3ae5elzj4LtuiDLL0V47D0=; b=kAty1dAuWbzUdmzP+3aIVRBChV
	aj+rf1SaRfWCmuqynOAd0kvOT9AKkyXfT+En04CF4dD3vEzAjyt+g1zgm9VogJ1HzYNiq9G9byIqq
	053zW/zNaQaYFuloAG5Nn3/MSo/GOTcp7DT73PNg3ruwiaDrBNw9ux3SciYcviiiECcqPoI25uG5X
	Iu+muMMtUsCgib6frzUHAeCiaeOv//Z2rdFo59tEzQmzZCT52hjdHSR+xhuwG1ZjfMqh4FsocG31y
	DqTL+rr1Dog9TVh2Zw1vLF67MIlFDU/BGo3q3HpNGhbDUmNB3A7D4gS2ANv2/rucOZ6NzFF0Oy0cV
	MaQ9NB4Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi8fY-000000025D6-17VI;
	Mon, 28 Dec 2026 11:13:36 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xi8fX-000000025Cz-1tlj
	for linux-arm-kernel@lists.infradead.org;
	Mon, 28 Dec 2026 11:13:35 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8750560A98;
	Mon, 28 Dec 2026 11:13:34 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 418FE1F000D9;
	Mon, 28 Dec 2026 11:13:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798456414;
	bh=94lUN8bDDtuBa6EcsSilS3ae5elzj4LtuiDLL0V47D0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Yul2m1vxz8jDLPUjDztvw0CGlSeg6aHn4yl/C8zEBSsuro2CHHYs1f6n4amA7FJPf
	 4VvE6M3m8ODn9DWVDDm20xoLtDYNGK6Vihxv4R9Iob+QfsN3aRK9cPiWb/sFL9cOm3
	 TjE/+zERgBMsXmD1FWqMaWmBJmvjW4Tqp3zNT7AmJVZf8aLP2aUIs92KZPuMPiyoJh
	 ohUVK2U6j/uoZouc8KKeElKkzR0+6iImO96ytkaySDcK6Rke7opMx0W/IIqMD2iqMn
	 QFaVypwuJlxU5pcti6/vAfQyEvJYTa9WbzSUG7vhiv7HxaTsQ/krup8bZhXWUOOTh1
	 A23Yjlk8XeQ2Q==
Date: Mon, 28 Dec 2026 12:13:30 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Patrick DELAUNAY <patrick.delaunay@foss.st.com>
Cc: Ulf Hansson <ulfh@kernel.org>, 
	Alexandre TORGUE <alexandre.torgue@foss.st.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Maxime Coquelin <mcoquelin.stm32@gmail.com>, Linux STM32 <linux-stm32@st-md-mailman.stormreply.com>, 
	linux-pm@vger.kernel.org, devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 1/7] dt-bindings: power: st: add STM32MP PM domain
Message-ID: <20261228-ubiquitous-clay-swift-e5dec8@quoll>
References: <20261203171721.1525015-1-patrick.delaunay@foss.st.com>
 <20261203181556.v3.1.If3d55e03486413ca40ac73f9bf07046e76a00f0a@changeid>
 <20261209-transparent-imported-husky-53b2bf@quoll>
 <de073fa0-f188-4a81-aefd-70f7dd0327bd@foss.st.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <de073fa0-f188-4a81-aefd-70f7dd0327bd@foss.st.com>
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
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026 at 07:43:22PM +0100, Patrick DELAUNAY wrote:
> > Same comments as before, as previous explanation was unreadable. Please
> > respond using "normal" email clients, so text is properly wrapped.
> >=20
> > I understand zero from this:
> > https://lore.kernel.org/lkml/7493faea-092a-412b-8332-8fd68d20057e@foss.=
st.com/
> > because it is just one big flow of text.
> >=20
> > This device does nothing, your drivers do nothing. Express the
> > dependency of devices on final power domains without intermediaries.
> >=20
>=20
>=20
> I understand your concern. Let me clarify what the D1 domain represents
> and why I added it.
>=20
> D1 is a real hardware power domain in PWR, powered by VDDCPU, and it
> includes the Cortex-A35 cluster. The corresponding power switch is
> managed by OP-TEE, not by the Linux genpd node.

Then please point me to driver code which talks with Optee when this
domain has to be turned on/off.

>=20
> STM32MP SoCs have a functional dependency: for devices assigned to
> CPU1 (the Cortex-A35 cluster), RCC provides the required clocks only
> while the cluster is active. These devices are otherwise powered by
> VDDCORE and belong to the PWR D2 domain, which is not represented in
> the Linux device tree.
>=20
> The wake-up path is separate from this clock dependency. For example,
> a USART wake-up interrupt is routed through EXTI1, which belongs to
> ret_pd. During S2Idle, ret_pd must remain active for wake-up, while
> cluster_pd should be allowed to power down so that the system can enter
> Stop1.
>=20
> With the current PSCI/genpd behavior, attaching the USART directly to
> cluster_pd also propagates its active wake-up requirement to
> cluster_pd. As a result, cluster_pd remains on and Stop1 cannot be
> entered.
>=20
> The proposed d1_pd represents only the clock dependency: the device
> depends on d1_pd, which is a child of cluster_pd. The device's wake-up
> path goes separately through EXTI1 to ret_pd. This allows ret_pd to
> remain active for wake-up without keeping cluster_pd active.
>=20
> The expected S2Idle states with the added D1 domain are:
>=20
> - When device wake-up is disabled:
>    - Device PM state: suspended
>    - d1_pd and cluster_pd: OFF
>    - EXTI wake-up: disabled
>    - ret_pd: OFF
>    - PSCI idle mode: LPLV-Stop1
>=20
> - When device wake-up is enabled:
>    - Device PM state: suspended
>    - d1_pd and cluster_pd: OFF
>    - EXTI wake-up: enabled
>    - ret_pd: ON
>    - PSCI idle mode: Stop1 or LP-Stop1
>=20
> The CPUIdle states with the added D1 domain are:
>=20
> - When the device is active:
>    - Device runtime-PM state: active
>    - Device interrupt: any
>    - d1_pd, cluster_pd and ret_pd : ON
>    - PSCI idle mode: N/A (Run)
>=20
> - When the device is suspended and its interrupt is disabled:
>    - d1_pd and cluster_pd: OFF
>    - EXTI runtime-PM state: suspended
>    - ret_pd: OFF
>    - PSCI idle mode: LPLV-Stop1
>=20
> - When the device is suspended and its interrupt is enabled:
>    - d1_pd and cluster_pd: OFF
>    - EXTI runtime-PM state: enabled
>    - ret_pd: ON
>    - PSCI idle mode: Stop1 or LP-Stop1
>=20
> In CPUIdle, the expected behavior is unchanged. In S2Idle, this
> separation allows Stop1 to remain available when the device's wake-up
> source is enabled.
>=20
> I agree that the Linux genpd node may look like an unnecessary
> intermediary. Is there a way to represent these separate clock and
> wake-up dependencies without it, using the current genpd/PSCI model?

That's long text, readable, but unfortunately way past my allocated time
for one email. So I fed it to Claude and it agrees - this does not
represent hardware and it is instead a driver workaround.

Below is Claude's slop-reply, maybe useful, maybe not:

 - In hardware, these peripherals live in D2 (VDDCORE), not D1.
   Describing them as D1 consumers is wrong for that reason alone.
 - The "clock only while the cluster is active" dependency belongs to
   RCC, or the clock provider. It isn't a power domain property of the
   peripheral.
 - If attaching wakeup devices to a PSCI cluster domain wrongly keeps it
   on, fix it in genpd or PSCI: the wakeup flag handling, or a way to
   say the wakeup path is EXTI =E2=86=92 ret_pd (for example, the EXTI or
   irqchip side holding ret_pd). Don't add a fake domain to DT to dodge
   the flag.
 - DT has to describe hardware. A node that only exists to steer Linux
   suspend policy fails that test.

Best regards,
Krzysztof


