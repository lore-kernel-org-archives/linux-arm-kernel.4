Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 616A6606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 12:54:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eYjLCsWa;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Oy/tPrnc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=7I2pujMOtIMHp5HVvjZM6cYS/b5uv3C67Smd/CPA5jU=; b=eYjLCsWaBz6dVP
	FWWHF6R63QkXEtc4KSvw6KpHGZYY6AXGro9HRYTGf9rHu2umMZXVDI6uGenEpUU4GdSBlALHcg/3J
	BE1wEQ7mkaLAcnFk3+D+Lu7HmmzEvb2RD/bbKhnrvBjx+NPyYnoXWeJwEMDB+DkEEiEjOJCnyuirx
	aj0PtWCEnEkDUnu5sp9Enw7ULpFOidSulbdDT7jMQZNV2IpujGsu9gahWzu2twLfSw1B3ztCJ30Dw
	D6SOxGhf4Lwp2Z2wNSCwtjd5sCaxsw85BH6sQ6ZQfk8W6MiMwm7Y3CWAl1FHpyhBsAIbiwKufs7kf
	XPo+1rEs+j094GL2wyJQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaYF0-00000005htw-2A8d;
	Mon, 07 Dec 2026 12:54:50 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaYEz-00000005htX-0g6a
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 12:54:49 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 5CF2C61FFC;
	Mon,  7 Dec 2026 12:54:48 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 80BB61F00A12;
	Mon,  7 Dec 2026 12:54:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796648088;
	bh=7I2pujMOtIMHp5HVvjZM6cYS/b5uv3C67Smd/CPA5jU=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=Oy/tPrncVBWbG7Y3WKbr7bu0b4XD57xzZekJwjjh1q1FUJBSldrCoYi2vFOC4AV5U
	 rNySCO8L6t6/OpkHc+a0GbqBDix3/5QfSLFLf/GnMEY0AZogG5d5Ubg/FXGKO5BJKs
	 J85iU5rrbpiVjHULWA1I3PukrUOBKIxYOmsz9SWRQae+CWLQ9MiSfK6ROsxV3wtuah
	 vdMAuaBxbZ/iIoJSr1WrewWLCYD2Soa6YCZBR72cgAvtVrl9vsna12GHoTdMozSJfE
	 jf4kR4oJ+Gs1BLkDBAc2JWBx1Wbvm3Kvv12wYZIkgtylHMvSCGcFGDuz6Igxl6ambl
	 IMVIjUO3/iXag==
From: Mark Brown <broonie@kernel.org>
To: Liam Girdwood <lgirdwood@gmail.com>, 
 Vincenzo Frascino <vincenzo.frascino@arm.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, Michal Simek <michal.simek@amd.com>, 
 Dhanunjanrao Katta <katta.dhanunjanrao@amd.com>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 naveen.gaddipati@amd.com, git@amd.com
In-Reply-To: <20261130071020.2144873-1-katta.dhanunjanrao@amd.com>
References: <20261130071020.2144873-1-katta.dhanunjanrao@amd.com>
Subject: Re: [PATCH v2 0/6] ASoC: xlnx: update audio formatter support
Message-Id: <179640923340.164407.15561516038239678505.b4-ty@b4>
Date: Fri, 04 Dec 2026 18:33:53 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2027; i=broonie@kernel.org;
 h=from:subject:message-id; bh=oA2VrmgSrXcqJUhhwrZyIXJRT9PuXByMJIf9UXDw6Q0=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLLF1ky2+JfxLaWgaKvnYcvf3MLibyvEk1t4d089Lxtc+
 611xRHJjlIWBjEuBlkxRZa4LO6X9SWv1/AdXNgGM4eVCWQIAxenAEykz5SR4airdd1q01lhXYof
 9119rxTBNfH9Dbl1ipenN37tCWdqXcnwP+UI//EnDawbLD6nxrrpRRtc8rE7t/na5zYRi2dKE+o
 fcwEA
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DATE_IN_PAST_48_96,
	DKIMWL_WL_HIGH,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 30 Nov 2026 12:40:14 +0530, Dhanunjanrao Katta wrote:
> ASoC: xlnx: update audio formatter support
> 
> This series updates the Xilinx audio formatter driver and bindings.
> 
> It adds the AXI4-Stream clocks, enables the required clocks in the
> driver, takes the DMA address width from the device tree, and adds
> support for up to eight channels.
> 
> [...]

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/sound.git for-7.5

Thanks!

[1/6] ASoC: dt-bindings: xlnx,audio-formatter: move allOf to the bottom
      https://git.kernel.org/broonie/sound/c/5cd76f2e304a
[2/6] ASoC: dt-bindings: xlnx,audio-formatter: add the AXI4-Stream clocks
      https://git.kernel.org/broonie/sound/c/6fd68981ecbc
[3/6] ASoC: dt-bindings: xlnx,audio-formatter: add xlnx,addrwidth
      https://git.kernel.org/broonie/sound/c/43ea69e5eb27
[4/6] ASoC: xlnx: formatter: get the stream and audio clocks
      https://git.kernel.org/broonie/sound/c/441913a93646
[5/6] ASoC: xlnx: formatter: set the DMA mask from xlnx,addrwidth
      https://git.kernel.org/broonie/sound/c/c08293505965
[6/6] ASoC: xlnx: formatter: advertise up to eight channels
      https://git.kernel.org/broonie/sound/c/6cfd4e521f07

All being well this means that it will be integrated into the linux-next
tree (usually sometime in the next 24 hours) and sent to Linus during
the next merge window (or sooner if it is a bug fix), however if
problems are discovered then the patch may be dropped or reverted.

You may get further e-mails resulting from automated or manual testing
and review of the tree, please engage with people reporting problems and
send followup patches addressing any issues that are reported if needed.

If any updates are required or you are submitting further changes they
should be sent as incremental updates against current git, existing
patches will not be replaced.

Please add any relevant lists and maintainers to the CCs when replying
to this mail.

Thanks,
Mark


