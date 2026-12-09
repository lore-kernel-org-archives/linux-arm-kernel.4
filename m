Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA793606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 19:14:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jmv/BAgT;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q7vqLBpO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ztfD83uSbu9RA+4WI9I0IoHZ27I+m2hqL8keD8h3cVM=; b=jmv/BAgTCofS2G5eERpuc9itF7
	9ddwH/Hd6vc3DgR8cWqJU2ZV7O2FOzWFEVADOw/vkOR9vAIhJB7KyyBNO+I/xGLCFrbtYW+3Nj05v
	xeNIm7hvSSPYuWQ/HYU6nyLmHpXCry0NNXqsxoAMjGGJaHQEOLOaDZg7DqzburtMJGD6p2qIrQab8
	8TGB12mMv7V/+mwc10bSki2AdjGSToH8PWX3EDoclRk6pXSjA/v1ZCITAF+huEa65QFdt2fOqMTz4
	4/JHOcOtQj7pnbEkd+Za0E6l6f2muoZNk+hx731sCaHUFwnAM1FSaKwrXcof5tZskA5YhfFYQrptD
	p7ZK1IVA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbN7p-0000000D3H5-3Xne;
	Wed, 09 Dec 2026 19:14:49 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbN7p-0000000D3Gx-0EOJ
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 19:14:49 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 29A3043BF8;
	Wed,  9 Dec 2026 19:14:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D05861F0092B;
	Wed,  9 Dec 2026 19:14:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796843688;
	bh=ztfD83uSbu9RA+4WI9I0IoHZ27I+m2hqL8keD8h3cVM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Q7vqLBpOtL9qJyrv2wYvgDPHw2y6P6cPaFzbDdN0HOjJExcY5/F6wLwkgFRcIg1Y/
	 lAfmHeMihrVAE85V2P53Zd33a0cksy37CIJFNZr2biyxTvE6I0tt2h8HTKkMpeZu6/
	 Ra4omRUlj2Kdh+LUrE439xDhBKMzUk8itPDqm6n+Fvh4gKj0Bcxr+Ct4qxOzXMYpMn
	 J/8C0oHXT6qBJOL/or0HPdYF2jXntQT52lkCHilG1hlOfstWLee3PcGX60ns9xd5+R
	 A+rknL9yJlvotoTMFar+B9S86M7GZf0+miteP8Y0M+aIL7d2NvByRO8uH756lxjmuT
	 VRAcyi4l4xSgw==
Date: Wed, 9 Dec 2026 13:14:46 -0600
From: Rob Herring <robh@kernel.org>
To: Andrew Davis <afd@ti.com>
Cc: Ahmad Fatoum <a.fatoum@pengutronix.de>, Nishanth Menon <nm@ti.com>,
	Vignesh Raghavendra <vigneshr@ti.com>,
	Tero Kristo <kristo@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
	kernel@pengutronix.de, f.diener@pengutronix.de,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/3] dt-bindings: soc: ti: add AM62 DEVSTAT syscon
Message-ID: <20261209191446.GC3758839-robh@kernel.org>
References: <20261201-am62x-devstat-v1-0-f4ad99454fa2@pengutronix.de>
 <20261201-am62x-devstat-v1-1-f4ad99454fa2@pengutronix.de>
 <20261208163534.GA449882-robh@kernel.org>
 <7fc2010b-b2c5-42e7-981a-5525705d44a2@ti.com>
 <20261208201140.GA2241606-robh@kernel.org>
 <388bd0cb-f5ac-4d69-9ceb-512cb7ff41fb@ti.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <388bd0cb-f5ac-4d69-9ceb-512cb7ff41fb@ti.com>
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 08, 2026 at 03:52:41PM -0600, Andrew Davis wrote:
> On 12/8/26 2:11 PM, Rob Herring wrote:
> > On Tue, Dec 08, 2026 at 11:12:01AM -0600, Andrew Davis wrote:
> > > On 12/8/26 10:35 AM, Rob Herring wrote:
> > > > On Tue, Dec 01, 2026 at 03:45:18PM +0100, Ahmad Fatoum wrote:
> > > > > The DEVSTAT register in the WKUP_CTRL_MMR0 module, at 0x43000030 on
> > > > > the AM62x [1] and at 0x43010030 on the AM62L [2], holds the boot mode
> > > > > configuration that the mask ROM evaluates to select the boot medium.
> > > > > Software can rewrite it prior to a warm reset to boot from a
> > > > > different medium next time, e.g. SD or USB DFU.
> > > > > 
> > > > > This readily matches syscon-reboot-mode, but lacks a binding for
> > > > > its parent syscon.
> > > > > 
> > > > > Add a dedicated binding for the register with an optional reboot-mode
> > > > > child. syscon.yaml isn't extended instead, because it allows neither
> > > > > simple-mfd nor child nodes. The AM62L gets its own compatible, because
> > > > > its ROM supports a different set of boot devices.
> > > > > 
> > > > > [1] https://www.ti.com/lit/pdf/spruiv7
> > > > > [2] https://www.ti.com/lit/pdf/sprujb4
> > > > > 
> > > > > Signed-off-by: Ahmad Fatoum <a.fatoum@pengutronix.de>
> > > > > ---
> > > > >    .../bindings/soc/ti/ti,am62-devstat.yaml           | 54 ++++++++++++++++++++++
> > > > >    1 file changed, 54 insertions(+)
> > > > > 
> > > > > diff --git a/Documentation/devicetree/bindings/soc/ti/ti,am62-devstat.yaml b/Documentation/devicetree/bindings/soc/ti/ti,am62-devstat.yaml
> > > > > new file mode 100644
> > > > > index 000000000000..1a9b5d2fc68e
> > > > > --- /dev/null
> > > > > +++ b/Documentation/devicetree/bindings/soc/ti/ti,am62-devstat.yaml
> > > > > @@ -0,0 +1,54 @@
> > > > > +# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
> > > > > +%YAML 1.2
> > > > > +---
> > > > > +$id: http://devicetree.org/schemas/soc/ti/ti,am62-devstat.yaml#
> > > > > +$schema: http://devicetree.org/meta-schemas/core.yaml#
> > > > > +
> > > > > +title: Texas Instruments AM62 DEVSTAT Syscon
> > > > > +
> > > > > +maintainers:
> > > > > +  - Ahmad Fatoum <a.fatoum@pengutronix.de>
> > > > > +
> > > > > +description:
> > > > > +  The DEVSTAT register in the AM62x and AM62L WKUP_CTRL_MMR0 holds the
> > > > > +  boot mode configuration that the mask ROM evaluates to select the boot
> > > > > +  medium. Software can rewrite it prior to a warm reset to boot from a
> > > > > +  different medium next time.
> > > > > +
> > > > > +properties:
> > > > > +  compatible:
> > > > > +    items:
> > > > > +      - enum:
> > > > > +          - ti,am62-devstat
> > > > > +          - ti,am62l-devstat
> > > > > +      - const: syscon
> > > > > +      - const: simple-mfd
> > > > > +
> > > > > +  reg:
> > > > > +    maxItems: 1
> > > > > +
> > > > > +  reboot-mode:
> > > > > +    $ref: /schemas/power/reset/syscon-reboot-mode.yaml#
> > > > > +    description:
> > > > > +      Reboot modes selecting the boot medium for the next warm boot
> > > > > +
> > > > > +required:
> > > > > +  - compatible
> > > > > +  - reg
> > > > > +
> > > > > +additionalProperties: false
> > > > > +
> > > > > +examples:
> > > > > +  - |
> > > > > +    syscon@30 {
> > > > > +        compatible = "ti,am62-devstat", "syscon", "simple-mfd";
> > > > > +        reg = <0x30 0x4>;
> > > > 
> > > > Looks to me like the parent of this is already some form of
> > > > syscon/simple-mfd. And with a single function defined, this is not a
> > > > *multi* function device.
> > > > 
> > > 
> > > Agree on this not being a "simple-mfd", but the parent region is not
> > > a "syscon". It is a "simple-bus" as it contains a mix of syscon like
> > > register spaces in addition to normal device nodes (like "ti,am654-chipid").
> > > 
> > > There is some debate on if the parent *should* have just been a
> > > "syscon", and going forward our new devices will be treating this
> > > region as one big syscon, but for existing devices it feels a bit
> > > late to go redo this.
> > 
> > Well, you have to modify the DT to add this anyways, so if it could all
> > be changed in a compatible way it wouldn't matter.
> > 
> 
> In one case we are only adding a new node, but if we were going to change
> the already existing parent, well we tried that before and got told no
> even after verifying there was no compatibility break[0]. (although in
> that example we going in the other direction, "syscon" to "simple-bus",
> but it was changing this same exact region just on different device)
> 
> > > > So get rid of this intermediate node. If "syscon-reboot-mode" doesn't
> > > > accept "reg" instead of "offset", then make it accept that.
> > > > 
> > > 
> > > That feels like it defeats the point of "*syscon*-reboot-mode"..
> > 
> > Having a "reg" entry does not preclude using a regmap. All "syscon"
> > means is provide a regmap. If a node has a MMIO address range, then it
> > should have "reg" (even if Linux doesn't currently use it).
> > 
> > > Maybe this devstat region being so simple could just be added to
> > > the trivial syscons list in bindings/mfd/syscon.yaml?
> > 
> > How? Those can't have child nodes.
> > 
> > I suppose you could make the syscon-reboot-mode driver handle the case
> > that the parent node is not a syscon. It could create a regmap from its
> > own node (using reg).
> > 
> 
> I was thinking we would have that driver take a phandle to the syscon node
> to use. This is how both neighboring compats "syscon-poweroff.yaml" and
> "syscon-reset.yaml" do this, they take a phandle + offset. For some
> reason "syscon-reboot-mode.yaml" only takes an offset and expects
> the parent to be the syscon. Would be easy to add the phandle support
> and still use the parent as fallback for compatibility.

That's probably because syscon-reboot-mode.yaml is newer and making all 
these bindings a child of their syscon is strongly preferred.

Rob

