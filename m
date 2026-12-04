Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F854606A326
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 12:56:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IaPRql9G;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WQBwHGw0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=T0I+NndsflyD3lW5fbMnYnq8oT2Ljit7sjbG8ixhDqw=; b=IaPRql9GQ4qHKr
	l/4tKqeEEtDFKTkxxeTQynCmi+J3VgY4K77sx1/m5G2JToxDS7HqOtphzu/bKwfud4joRn1By9IxF
	KNEljbWMnwnDnBHZ6FfO2NZIiP3rSk27oOKCSoRWCB7Ftg+orPvhAbsqfBKTPdNyBIX4cWfQA6l6V
	1aIa0G59c/tBo9lv86JStLsGzUI9vE1b/cjzPwkGO57b35mqMA5bc3hZ3mIOHkmvt5YLQHII+0AAj
	fLlezUjH/98hzc88dEHDdJ+8+0RIRyz5esAKRNtE3VE1xlOkyP6BuhJ1lhQBQV/Kf6F7owWOywmQx
	qTKlQcKLNpZoGlNYB7xA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaYGI-00000005iS7-28NX;
	Mon, 07 Dec 2026 12:56:10 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaYGH-00000005iRs-17os
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 12:56:09 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 0C3C241785;
	Mon,  7 Dec 2026 12:56:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D61201F00936;
	Mon,  7 Dec 2026 12:56:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796648168;
	bh=T0I+NndsflyD3lW5fbMnYnq8oT2Ljit7sjbG8ixhDqw=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=WQBwHGw0vRbAs49J3pWB5GaI+4kCa+CmyYsIA0dGTkWaKLDnYxEdZ1sCbxEmCphvM
	 NRtJ4XvLHgLIsvBO94W+3pJ9MF2Sk57kdBXXTDuaGIQNjkcbKmAXg6Vw8B2s1Z24ob
	 hIzymiJd3+6up63zAV7B+49Uz9dRdR6uXW7FlJFlZb9Ax2GMckAjQP4BRN/K8YoQRW
	 FyT+KbeM5uHpRwsChhKAnV3MM2wcGkyohwQWxQgu7SJ7Qebp2iDxLNoZVoIE+KGG0N
	 WZMGh9D5QQ+al1CMehbdvqxfvU9Ke4kCqdfldSObHwiDCS0skHekmuUzTu2Jd6RY+M
	 /7xknEkCb1r/w==
From: Mark Brown <broonie@kernel.org>
To: Lorenzo Bianconi <lorenzo@kernel.org>, Ray Liu <ray.liu@airoha.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, John Crispin <john@phrozen.org>
Cc: Christian Marangi <ansuelsmth@gmail.com>, devicetree@vger.kernel.org, 
 lei.dong@airoha.com, Linqi.zhang@airoha.com, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 linux-spi@vger.kernel.org, Rajeev.kumar@airoha.com, upstream@airoha.com, 
 Weifeng.xu@airoha.com, zhengping.zhang@airoha.com
In-Reply-To: <20261204185823.3797250-1-john@phrozen.org>
References: <20261204185823.3797250-1-john@phrozen.org>
Subject: Re: [PATCH v2 0/2] spi: airoha: add AN7589 support
Message-Id: <179641153876.1226717.5137700284214277053.b4-ty@b4>
Date: Fri, 04 Dec 2026 19:12:18 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1602; i=broonie@kernel.org;
 h=from:subject:message-id; bh=5aSb2Rg0jjec7Vn/HN/TaAEiMs1cRWVCDtHxrhcqN1g=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLLF1jxpPvRr57/e89PL7tyqeGj1JfvhjN8/Of//ezct5
 uscrwzOho5SFgYxLgZZMUWWuCzul/Ulr9fwHVzYBjOHlQlkCAMXpwBMJNuXkeHCRY1bHhe/bvc/
 UVG21lH8dNy7kD3PWRLOFhuw7pzYybaUkeGv8KKO9dMq3nNeEX/0+Efs0iLHhYt/VP6Yl/q5cPd
 JiwUMAA==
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

On Fri, 04 Dec 2026 19:58:21 +0100, John Crispin wrote:
> spi: airoha: add AN7589 support
> 
> The Airoha AN7589 carries the SPI-NAND controller of the EN7581. The
> one difference is the DMA address: the AN7589 takes 36 bits, with the
> upper 4 bits in a second register.
> 
> Patch 1 adds the compatible, with airoha,en7581-snand as the fallback.
> Patch 2 adds match data with the width of the DMA address, sets a 36
> bit DMA mask on the AN7589 and writes the upper address bits there.
> 
> [...]

Applied to

   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/spi.git for-7.5

Thanks!

[1/2] spi: dt-bindings: airoha: add AN7589
      https://git.kernel.org/broonie/spi/c/274c076f1b41
[2/2] spi: airoha: add support for AN7589
      https://git.kernel.org/broonie/spi/c/87992caa3f3b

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


