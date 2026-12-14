Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4D7A606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 03:24:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dvOrf26W;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N5i8zd65
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=PmtqxiseqmIeD0c8dJC5qWH0e3p61ID8sewRcUPFZC0=; b=dvOrf26WX1NnVu
	9/4CTvSjXUvAipt9pGm8Yp4vcCif/kEyr/a4jOKDx64jG//WmamuIsJZtYfl1PYLFI407kED5XRuq
	bDPyKmhH8UX4esC8M6VDDyFmKA93efZi64+flhRrzXrPo22ZoL/sux2WXLNG49QYF76zzS63/2gy1
	RfU33xW18Un6bPLM6Lh2HPq5iYKolknRwZRJhB1DOBs1kbYHvZ7jyUmTpP784aT+f4tPXNO3jtx4I
	QJP6h2Bf1ysQcQWdgim5W9Q3mQ6ZmEnoVm/zPtna9naUHsqRbtT703olAhXmRuqagz0Izv06otwCr
	L3b/nJRsTMUYbRIpCJWQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcwfu-000000067BP-0O6T;
	Mon, 14 Dec 2026 03:24:30 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcwfs-000000067BJ-2Xyk
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 03:24:28 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id C83CD60E89;
	Mon, 14 Dec 2026 03:24:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EDAC91F00936;
	Mon, 14 Dec 2026 03:24:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797218666;
	bh=PmtqxiseqmIeD0c8dJC5qWH0e3p61ID8sewRcUPFZC0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=N5i8zd658R0s+bp9C4SESL199/4ijLBdhEmYuFwxPiWx/u4ZAiGhBnPFP7WSvRjkK
	 mkTMABvEHK4F8ecHA6BYGs/vPMO9FOW/ca71sBr54FWriJlRJtvye/3N3OEcngoj1o
	 eIcS6e+MBuaNQg71T/io0ygImYj/MfTJtPMLA0EQzzglbjbtoFzaKGZTQjeTztyPl7
	 9vLUBcWv2XSeijyHzGPmKctuGQNRD4u7sPCNeOTmzB6mO35reQFqXVcMEWlOAhn+I6
	 2y+vHdEV0fessJwQJXIxKGcJ1Bv6010nm4fSh4/ErZQT3HGPaD0J/jaPV+370maEVx
	 i2BNJNtlnZuaw==
From: Bjorn Andersson <andersson@kernel.org>
To: Abel Vesa <abelvesa@kernel.org>,
	Alexandre Torgue <alexandre.torgue@foss.st.com>,
	Conor Dooley <conor+dt@kernel.org>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Henrik Rydberg <rydberg@bitmath.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Maxime Coquelin <mcoquelin.stm32@gmail.com>,
	Rob Herring <robh@kernel.org>,
	David Heidelberg <david@ixit.cz>
Cc: Petr Hodina <petr.hodina@protonmail.com>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-arm-msm@vger.kernel.org,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	phone-devel@vger.kernel.org,
	Marco Mattiolo <marco.mattiolo@hotmail.it>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Abel Vesa <abel.vesa@oss.qualcomm.com>
Subject: Re: (subset) [PATCH v10 0/2] Input: support for STM FTS5
Date: Sun, 13 Dec 2026 21:24:21 -0600
Message-ID: <179721856151.1331308.17075928458582603839.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210-stmfts5-v10-0-e3b112c55617@ixit.cz>
References: <20261210-stmfts5-v10-0-e3b112c55617@ixit.cz>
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
X-Spam-Status: No, score=-10.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Thu, 10 Dec 2026 00:07:22 +0100, David Heidelberg wrote:
> Note: v10 sent to prevent imediate changes due to Pixel 3 XL touchscreen
> upstreaming, so let's do the pin grouping here.
> 
> Used on various phones. Minimal viable driver.
> 
> Includes device-tree enabling touchscreen on Pixel 3.
> Also, tested on Xiaomi Mi 8 (device-tree is not yet inside the mainline).
> 
> [...]

Applied, thanks!

[1/2] arm64: dts: qcom: sdm845-google: Group touchscreen pins, add mode-switch pin
      commit: 457855803966543b2fa0d6407e87df50820ec572

Will pick patch on the other side of the merge window, since we're so close to
the merge window and patch 2 requires the fresh release of dtschema.

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>

