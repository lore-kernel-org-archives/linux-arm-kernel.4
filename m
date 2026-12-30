Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0172E606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 02:08:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZEz0x+eq;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aK4Ul42G
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:References:In-Reply-To:Message-ID:Date
	:Cc:To:From:Subject:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Wy9askk/bmns5Xw+9nRZWd1af+ONt2MQH+B2s8nV+TA=; b=ZEz0x+eqo8sr6QUklUJ7RQu/XW
	r4MxAf5X7tVj0wPEQIthWmEyBfG0DFtvmgUKoGMvRaTgmu+lYdHSKqD6xrmVfXh3yotXTOlyKne0X
	NC/Rv7AHiYL013E5Cq2MdksdzV/R9CtRDSD7ZNAhFFT17KNBnlX9ITiK/whN23jiEtBSNKSWzrTxr
	GPxZPlWbcT/BBoPyiemo+IurSoVBRiAz6dV6YIVb0UZgHrc5EIWJ9Qi0rNFP6SG6Mt57fdAZcU+xN
	xfYnEyXo70yDh4ZUtT1lQxZuqGcJjr8VNdhhXw+UX93esGGpL0NdobtyJqmChL4anhj1Ph56N+AIg
	7W7i1Sow==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xij6w-00000004uNX-0ReL;
	Wed, 30 Dec 2026 02:08:18 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xij6u-00000004uNA-2tEG;
	Wed, 30 Dec 2026 02:08:16 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 143B1404DD;
	Wed, 30 Dec 2026 02:08:16 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 510FF1F000DA;
	Wed, 30 Dec 2026 02:08:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798596496;
	bh=Wy9askk/bmns5Xw+9nRZWd1af+ONt2MQH+B2s8nV+TA=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=aK4Ul42G55avyPkVKXgVxacbMLjyPKQEjCzACT5yOfkaGKEQLI3hXUQ5P6x5V8My+
	 uAI8JlCD1e2KCyLS6be6uQb9BFCeCQCk3Ne3XRCYohRD+6damr9OWarFfDuE4hJi27
	 zyTwIZbYq/Dqz99QkayubgjxeIzA5IZojW3888KMDNKEfpMqn1PMnTycxOozDTK3Bg
	 1n67uaLVcZvYcTfMvJg/aMdeb5XImWCK6Dmj35c2MO+5CKkNPia8RjVLHhCmtzcsKU
	 nxEppIcgDHIi+rj+sUWUBIC+jsXpuk+5PLa6Omo6rCRlppnNtausAMRrumQaYC9ZIl
	 pqy/NJ6NDynHQ==
Subject: Re: [PATCH net 2/3] net: pcs: xpcs: fall back to VSMMD 1 for PMA ID
From: netdev-bot+sashiko@kernel.org
To: coiaprant@gmail.com
Cc: netdev@vger.kernel.org, andrew@lunn.ch, hkallweit1@gmail.com,
 linux@armlinux.org.uk, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, pabeni@redhat.com, heiko@sntech.de,
 linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org,
 florian.bezdeka@siemens.com
Date: Wed, 30 Dec 2026 02:08:14 +0000
Message-ID: <179859649491.2435140.6301033976770217751@kernel.org>
In-Reply-To: <20261226015110.3693417-2-coiaprant@gmail.com>
References: <20261226015110.3693417-2-coiaprant@gmail.com>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The commit message says existing XPCS users never enter the
  new VSMMD1 fallback, and that NXP SJA1105/SJA1110 pre-initialize…

--

net: pcs: xpcs: fall back to VSMMD 1 for PMA ID

This commit makes xpcs_read_ids() retry the PMA ID read from the vendor
specific MMD 1 registers 0/1 when the standard PMA/PMD MMD reads back as all
zeros or all ones. It also changes the Rockchip RK3568 glue driver to expose
its vendor register bank as MDIO_MMD_VEND1 instead of MDIO_MMD_PMAPMD.

> diff --git a/drivers/net/pcs/pcs-xpcs.c b/drivers/net/pcs/pcs-xpcs.c
> index a1f7817b571a1..2e40d0fb3fe09 100644
> --- a/drivers/net/pcs/pcs-xpcs.c
> +++ b/drivers/net/pcs/pcs-xpcs.c
> @@ -1376,10 +1376,30 @@ static int xpcs_read_ids(struct dw_xpcs *xpcs)
>  	if (ret < 0)
>  		return ret;
>  
> +	id |= ret;
> +
> +	/* If Device IDs are all zeros or ones, then PMA/PMD is not
> +	 * implemented in the standard MMD.  Fall back to Vendor MMD 1,
> +	 * which has the same PMA ID register layout.
> +	 */
> +	if (!id || id == 0xffffffff) {
> +		ret = xpcs_read(xpcs, MDIO_MMD_VEND1, DW_SR_VSMMD_PMA_ID1);
> +		if (ret < 0)
> +			return ret;
> +
> +		id = ret << 16;
> +
> +		ret = xpcs_read(xpcs, MDIO_MMD_VEND1, DW_SR_VSMMD_PMA_ID2);
> +		if (ret < 0)
> +			return ret;
> +
> +		id |= ret;
> +	}

[Severity: Medium]
Does this fallback always run on SJA1105R/S, the SJA1105 variants with an
SGMII PCS? The commit message says:

    Existing XPCS users are unaffected, because none of them enter the
    fallback:
    [ ... ]
     - NXP SJA1105/SJA1110 pre-initializes info.pma via platform data, so
       the final assignment is skipped regardless.

The SJA1105 accessor returns 0xffff for every MMD other than VEND1 and VEND2:

drivers/net/dsa/sja1105/sja1105_mdio.c:sja1105_pcs_mdio_read_c45() {
	...
	if (mmd != MDIO_MMD_VEND1 && mmd != MDIO_MMD_VEND2)
		return 0xffff;
	...
	rc = sja1105_xfer_u32(priv, SPI_READ, addr, &tmp, NULL);
	if (rc < 0)
		return rc;
	...
}

The two MDIO_MMD_PMAPMD reads in xpcs_read_ids() then assemble to 0xffffffff,
so the new condition is true on every probe of a used SGMII port.

VEND1 registers 0/1 are not intercepted by the accessor, so the fallback
issues two real SPI reads. Before this patch, xpcs_read_ids() generated no SPI
traffic on this switch.

If either of those reads returns an error, can that now fail the setup of the
whole switch?

sja1105_setup()
  sja1105_mdiobus_register()
    sja1105_mdiobus_pcs_register()
      xpcs_create_pcs_mdiodev()
        xpcs_create()
          xpcs_init_id()
            xpcs_identify()
              xpcs_read_ids()

There also doesn't seem to be any platform data on this path.
sja1105_mdiobus_pcs_register() creates the PCS from a bus and address only:

	pcs = xpcs_create_pcs_mdiodev(bus, port);

mdio_device_create() zero-initializes the mdio_device and doesn't set
platform_data, so xpcs_init_id() takes this branch:

	if (!info) {
		xpcs->info.pcs = DW_XPCS_ID_NATIVE;
		xpcs->info.pma = DW_XPCS_PMA_ID_NATIVE;
	}

The final info.pma assignment in xpcs_read_ids() is therefore not skipped. On
SJA1105R/S, info.pma changes from the previous constant 0xfffffc00 to the
masked contents of VSMMD 1 registers 0/1.

The value change looks benign unless it happens to match
WX_TXGBE_XPCS_PMA_10G_ID or MP_FBNIC_XPCS_PMA_100G_ID.

SJA1110 has no platform data either. sja1110_pcs_mdio_read_c45() sends the
PMAPMD reads to the hardware, so it would enter the fallback too if those
registers read back as all zeros or all ones. That can't be determined from
the source alone.

Has this been tested on the NXP switches? Alternatively, could the fallback be
avoided there, for example by synthesizing a PMA ID in the accessor as is
already done for the PCS ID?

Could the commit message also be corrected for the NXP case?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261226015110.3693417-1-coiaprant%40gmail.com

