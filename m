Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A403C606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 27 Dec 2026 04:35:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FarBJtdG;
	dkim=pass (1024-bit key) header.d=vip.qq.com header.i=@vip.qq.com header.a=rsa-sha256 header.s=s201512 header.b=qDI1nwHC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Subject:Cc:To:From:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Bnk9Z3sck5eUElAFqRAAIVgebP6WRgeHm+Jn2nqvKK4=; b=FarBJtdGQ6ZY4k
	XWnFSSDfJ02EEJvCYEUwHP76Yp57+j89VWPyCnu8MqmxcIl2/SXLtGvWYDalKcVDQ2A9doHIEOOya
	53IxUEKLNJLET3hiDQLM0m7vxhIMSdqLybqAoLvsJjrFysqkzTpcfE2dyI2MuzMvVJQinwyu9OHK+
	6JhigLYRnpUOqPL1GpmXSY7/W0ErMuvznuewOpnW4hx+Rg6CI3UL8IMDkMIAADFz//5Ji0Q+Yi8ul
	Tp1cbM9UqxVk+P6T/YTIt+ougV+pZCyg4rlD7XVpzbu8TXMh1jgpnyTvqzLBAwPucwpOMP0taGAKz
	CnPRFypAUZlQEta2X+Cw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhfyt-00000000SGu-2PbS;
	Sun, 27 Dec 2026 04:35:39 +0000
Received: from out203-205-221-205.mail.qq.com ([203.205.221.205])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhfyp-00000000SFe-2nAi;
	Sun, 27 Dec 2026 04:35:37 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vip.qq.com;
	s=s201512; t=1798346131;
	bh=Bnk9Z3sck5eUElAFqRAAIVgebP6WRgeHm+Jn2nqvKK4=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=qDI1nwHCQzTqVLvFqWHWgxLF83ebhRZwXDSl2Hj885geETgLyj/DH/FYFQK5DJMHQ
	 mz1EhEH94BjZRPdK3jfGeoWO5cD2ps5y/INvKNP7yWPRoBKqdugahfKBH2zc/dGiUB
	 VuWYeIEiwNnz+iXcXQau3sZ+aNX4nxW30336/sSs=
Received: from localhost ([122.4.102.198])
	by newxmesmtplogicsvrszb51-1.qq.com (NewEsmtp) with SMTP
	id 8DD1E493; Sun, 27 Dec 2026 12:35:29 +0800
X-QQ-mid: xmsmtpt1798346129tnnnjf745
Message-ID: <tencent_3D3B3A49E6B75C36B286C5F68F5C85056009@qq.com>
X-QQ-XMAILINFO: OcN56dxiYj5TQ/GtjssZ30xRIGl4iipVymCkyx+V2N7kMgIXDpdjKMBGQeEIGA
	 8LJZmO6ktYa5ozkEAP7tmaVydZv/EhB6+O4rSm1e6BdQWa8PRqiD3bCylTXGnIN73Tm1Qv7vhP+j
	 WeJZSoT0GtRZd1XVd/y/xigd7o4fMo8fJWFrtTQu1nAM38GHUUtdFYwnc+WEKfXBNIsTAOFsn3jA
	 4B447fAMJH4ysXZRAPX+/aJCbd5toqeTd7T0I+0Gnr2emqPoHbrH7Kdy+Ya+Dmdw0hKof4fIo4Wl
	 ncvQdrxRJS66DttVMbL8c0hu6iwfGTEPFmb82hX4ObVewlfuY4CBcdUXkv6Mt1rbl6KIafjP8uEU
	 y/0Eb5PqZXL8G7TeNZCQePC86BMtfDocIFl0UYhjPY7AYMImv23GwB7H0lhYondUyAsda8Qasktx
	 myQAIrqwxTOvpEe1rnAEVSxY7EP595t3AWLhKRVbvwP0JxlZn08Tn4NIcTFfLOsk4FmByCjvTQST
	 kHdvf01N7oLg/lROqhhjJcF6FbhaR/BU433s0Li/gc/pRjG+SxFCXdTYUwWYrhbBSQ1u+bKVGP8T
	 wPXm7ih/ClopF8Sb4Ls5vVfZ/iHBCCaRXN3sSOene1cew1m2AMkGHzJIwBOZ7N2dMxJCn69hQCm3
	 3OpRBQ5al3yurXH5uYwTY/BcfxFAUhd0gGQcpokcWVOW4ux4tXCeHAppSCdwgV3AvuGSTmygzPQc
	 6vobULSHynMKjw7D2GBP2nJ1GArfkGvY68JuJS5f0I41XduYciUwsyqgw9rZtkRbR4Zpr0xRLaTB
	 CuDCU68jM8nd9OB9tP8IpaV1pMEt6sS2nP0YBFFvD2NTn/FzG+PYol/97SIl5yHzeUf6xNJ0SHEv
	 rYoo/UXaNK/LvNycKD8GQwWVUYBwK0xq/zXVcRVJKkBBFsYdknzh6ybWU1FY+HbGRwvZl+Fq+8gf
	 wmgvG0AYULOagAAOVq9TUk2FSh5RPN7OYuPRnUxeazU6t+milyEA3DUJnXh7QZm4TyVYh9W3wss+
	 ymrOHAloRQQU2eVonJQ6KFtHyjMeAXx4WuyGq7lVX/CrmT5Q/8jAwCFgLAE9WBO6v8y8biHBO4Rf
	 HNalYYvmO7P+ZUkHoQxwiKiCCdS3jtD8aGd/le
X-QQ-XMRINFO: M/715EihBoGS47X28/vv4NpnfpeBLnr4Qg==
Date: Sun, 27 Dec 2026 12:35:28 +0800
X-OQ-MSGID: <c749a9689fa171fe5c0dbdf937e345ce@vip.qq.com>
From: Ruiqi Liu <Pnut@vip.qq.com>
To: Mark Brown <broonie@kernel.org>,
 Heiko Stuebner <heiko@sntech.de>,
 Alexey Charkov <alchark@flipper.net>
Cc: Sebastian Reichel <sebastian.reichel@collabora.com>,
 Liam Girdwood <lgirdwood@gmail.com>,
 Shengfei Xu <xsf@rock-chips.com>,
 linux-kernel@vger.kernel.org,
 linux-rockchip@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] regulator: rk808: Use write-masked is_enabled for RK806
 LDOs
In-Reply-To: <cc3c128c-8e16-4eda-ad4c-2c45f2c70bce@sirena.org.uk>
References: <20261225-b4-rk806-ldo-is-enabled-v1-1-87e33e2ce3be@vip.qq.com>
 <ay8B7eWYmNs_wHuF@saturn>
 <tencent_660D88991E79098FC13A759ACFFFBBDC640A@qq.com>
 <cc3c128c-8e16-4eda-ad4c-2c45f2c70bce@sirena.org.uk>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_203536_041627_2DA1DFE9 
X-CRM114-Status: GOOD (  11.72  )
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
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 27, 2026 at 12:30:47AM +0000, Mark Brown wrote:
> Please send v2.

Thanks, Mark. Please leave v1 unapplied. As agreed with Alexey, I'll
hold the combined v2 until the RK3576 HDMI supplies are covered in a
common tree and we know that older DTBs will still keep the PHY powered.
That includes PHY supply management, keeping power on during DRM bind,
and the bindings and three board DT updates, or an equivalent fix.

Would an early [PATCH RFC v2] be useful for review? If so, I'd mark it
DO NOT APPLY and spell out the dependencies and old-DTB risk both up
front and below the separator. If a regression turns up after merging,
I'd ask to revert the regulator change and keep the independent supply
fixes.

I agree with Heiko's suggestion to "put all 3 into one patch".
https://lore.kernel.org/r/qCppsU-BS-m11u2Jwd8xcA@sntech.de

I'll use rk8xx_is_enabled_wmsk_regmap() for 22 outputs, covering all
seven RK801 rails, the 11 RK806 LDOs out of 21 rails, and the four RK816
bucks out of ten rails. The RK816 LDOs already use it. The affected ops
are

  RK801  rk801_buck_ops, rk801_reg_ops, rk801_switch_ops
  RK806  rk806_ops_nldo, rk806_ops_pldo
  RK816  rk816_buck1_2_ops_ranges, rk816_buck4_ops_ranges
         and a new rk816_switch_ops for DCDC3

For DCDC3 I'll copy rk808_switch_ops and change only is_enabled. This
leaves the shared RK808/RK818 ops and suspend handling of bits 2 and 6
in register 0x25 alone.

Only the v1 RK806 path was tested on a Cool Pi CM5 GenBook, with a
separate sysfs fix in that kernel. That did not cover off states or
RK3576 HDMI. For RK801 and RK816 I checked the manuals and driver. I
built the combined change for arm64 and checked it offline with
simulated reads.

I'll keep the three Fixes tags (f991a220a447, 5eb068da74a0 and
3e10bbd9c8a6), drop the stable request and use
stable+noautosel@kernel.org because late cleanup can cut HDMI power
without the matching PHY, DRM and DT changes. Sebastian, given the wider
scope and new ops, I'll leave off your v1 review tag and ask for a fresh
review.

In 66 in-tree DTBs at f0457033b I found 70 enabled RK806 PMICs. Of 760
explicit LDO nodes, 753 are always-on. The other seven have no in-tree
*-supply references. Three are the boot-on NLDO3 rails in Alexey's
series (rk3576-evb1-v10, rk3576-evb2-v10 and rk3576-khadas-edge-2l).

Could the board maintainers check what both NLDO3 outputs feed on
rk3588s-evb1-v10? Neither PMIC marks NLDO3 boot-on or always-on. The
board enables eDP and HDPTX, but I can't infer a connection from the DT.
The last two are NLDO5 on rk3588s-indiedroid-nova and rk3588s-odroid-m2.
Both DTS comments say unused per schematic. I haven't verified those
loads.

Thanks,
Ruiqi


