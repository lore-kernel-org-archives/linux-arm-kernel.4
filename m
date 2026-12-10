Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 850B0606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 10 Dec 2026 14:40:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=FsXdCahP;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jX+W7HBG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=MwFjiQIeq8Ve15loYXGurxOD/lphBmTVj35i0330RyY=; b=FsXdCahP9LKcyhX+xkriUVygKC
	gYhiwmfDULq1GnUS+DvSK1CTsUrD6vZW7MKWtSeTQ/xrYZCgJzdlFjHzcruuWSLlGQU/+qoe2XjKC
	y+s9MFitsJ0h262QY3Cw/DYaJCpFrcNhTWnolZWeAU/BluhU1PfmVNX7IMEKVAgnjKT5Bqf6qq38x
	ZM9L9TdsD0Si2zZJm3IKumPXixW9GxZ/uIX19A7bVHoSQrzlVDVu29b5ydyrtFpgQaSxy4b36y8SZ
	2QlF2s36vcp/AeKD0NgMET/CexcpIv6261bk1ZHg9y75US/1Nc1F6Vl6Xfjxu+X9j5U6XoqyMWAuT
	HEkRpEmw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbfKD-0000000FYXa-28FU;
	Thu, 10 Dec 2026 14:40:49 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbfKB-0000000FYX4-3xvN
	for linux-arm-kernel@lists.infradead.org;
	Thu, 10 Dec 2026 14:40:48 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 10FDE62C04;
	Thu, 10 Dec 2026 14:40:47 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C1F71F0092B;
	Thu, 10 Dec 2026 14:40:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796913646;
	bh=MwFjiQIeq8Ve15loYXGurxOD/lphBmTVj35i0330RyY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=jX+W7HBGDddEZ3CCtpPl//2+ngtHcljGDS9ufbjTQ2y0iIRGIxVALWzRIp3X6XTFf
	 bXL6CZYcFBzb1U+cTj685ukCSUauQJdG54flQXffOj363DOldDpbFS2GHSDd3PZO2e
	 +WGHIxcpkSIbog4h+VB3nkFDTedq7Xhrb6YZCsseP/cQvRDHX4n8bnrQ3+2uIJ6dOt
	 a1/147MIKjAqGqkojxDXfmyD7Gn9n4WB03k9WHvRYFwXm/UI+p4JMY4F5+5IIHrTwL
	 6N+H28kj8bo+fuGXHlkI1ONgkpRrqI1Q5TVl8E5fBSm3SddLsDGCau4XeYV2qQcF0B
	 pEBs71N2nRl2w==
Date: Thu, 10 Dec 2026 09:40:43 -0500
From: Brian Masney <masneyb@kernel.org>
To: Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>
Cc: Cristian Marussi <cristian.marussi@arm.com>,
	Brian Masney <bmasney+clk@redhat.com>,
	Sudeep Holla <sudeep.holla@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Jerome Brunet <jbrunet+clk@baylibre.com>, linux-doc@vger.kernel.org,
	Alberto Ruiz <aruizrui@redhat.com>,
	linux-arm-kernel@lists.infradead.org,
	Christophe Lizzi <clizzi@redhat.com>, linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org, arm-scmi@vger.kernel.org,
	Eric Chanudet <echanude@redhat.com>,
	Enric Balletbo <eballetb@redhat.com>,
	NXP S32 Linux Team <s32@nxp.com>, Jonathan Corbet <corbet@lwn.net>
Subject: Re: [PATCH RFC 0/2] firmware: arm_scmi: clock: stop discovering
 every clock at boot
Message-ID: <axq565ZBTk5v5yhg@x1g10>
References: <20261113-b4-scmi-clk-on-demand-v1-0-7fd162097b57@oss.nxp.com>
 <f04dd615-665c-4b29-bcda-f05a01fa5317@oss.nxp.com>
 <axKlnR6Mz6wt-Edn@pluto>
 <a213463a-b786-4168-8f75-5eaef0c480d3@oss.nxp.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <a213463a-b786-4168-8f75-5eaef0c480d3@oss.nxp.com>
User-Agent: Mutt/2.4.3 (2026-10-09)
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
X-Spam-Status: No, score=-8.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Ghennadi,

On Mon, Dec 07, 2026 at 08:26:28AM +0200, Ghennadi Procopciuc wrote:
> Thank you for taking the time to review the series and for the feedback
> on its intent.
> 
> I agree that the SCMI server is supposed to present each agent with a
> per-agent view: the specification requires that clocks an agent cannot
> access are not visible to it. Combined with the requirement that clock
> identifiers are sequential and start from 0, this means the clock IDs
> seen by an agent depend on how the platform is partitioned; any change
> in the partitioning renumbers the clocks.
> 
> On heterogeneous SoCs, a hardware firewall is often used to split the
> SoC resources into multiple domains, e.g. Linux and real-time. Users are
> free to decide which peripherals each domain owns, depending on their
> needs. For example, in one configuration Linux may boot with only the
> console and storage, while in another it may own the entire platform, or
> anything in between.
> 
> On the other hand, the clock IDs are referenced directly in the device
> tree, which is an ABI. If a strictly per-agent enumeration were used,
> the IDs would change with every partitioning, and a single upstream
> device tree could no longer describe the platform consumers would get
> the wrong clocks or fail to probe, which can leave the system unbootable
> when critical clocks, such as storage or console clocks, are affected.
> Building a dedicated firmware and device tree for every possible
> partitioning is not practical.
> 
> Given these constraints, the practical choice for such SoCs is a stable,
> system-wide clock ID space, with access restricted according to the
> partitioning. This does not have to break the per-agent model: clocks
> owned by another domain can remain visible as restricted clocks, where
> the agent can query them but any attempt to change their state, rate or
> parent is denied, as reported by CLOCK_GET_PERMISSIONS.

Putting the ID issue aside: The different configurations of the SoC
resources will need to be described in device tree with a series of
dts / dtsi / dtso files. You won't have one single DTS file that works
with all configurations.

Bringing it back to the ID issue: The issue for SCMI right now is that
the clock IDs need to start at zero, and be contiguous. How about if in
the firmware you gave each agent a virtual clock ID that's stored in a
table and is stable for that configuration, and use that virtual ID to
map it to the real clock ID in firmware? Then in the relevant DTS files,
you can just include a header file for the clock IDs that are relevant
for that particular configuration?

For example, take a look at arch/arm64/boot/dts/qcom/pm7250b.dtsi: It
uses PM7250B_SID, however that's not actually defined in the file, and
is defined in the files that include pm7250b.dtsi.

- arch/arm64/boot/dts/qcom/sm7225-fairphone-fp4.dts sets it to 4
- arch/arm64/boot/dts/qcom/qcm6490-fairphone-fp5.dts sets it to 8
- arch/arm64/boot/dts/qcom/qcm6490-idp.dts sets it to 8

So you could have different .h files with the various clock ID
configurations to keep a stable name in device tree, and allow the IDs
to be different.

Separately on your cover letter you mentioned the clk_disable_unused
step and I have a patch set to improve that.

[PATCH v4 0/9] driver: core: add a shared sync_state helper for clocks, interconnects, power domains
https://lore.kernel.org/linux-clk/20261206-clk-sync-state-v4-0-5990a685ecc6@redhat.com/

Brian

