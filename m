Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FEEF606A338
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 00:07:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=K2kAfWt9;
	dkim=pass (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=AKMgFHt8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=g4BpRsCrCCl0fKezMXaFKbOYDGd+MCQs0L3GMPx4BnE=; b=K2kAfWt97Gp+G8
	sHS5mFLLMETRbuL5Y57v4w3bLsoP+kL4eaZM6ba0dm6Gt7t5njn7tddnJ+4G/GoEsOSTBDLCyN0Jb
	b52Hiv0F2UlGcDa+0IwGc1vShpXovcElKn0f2PwRdUJG6T5al2YCPF75rDj0K5Tk5JKU4T2Pg1p2J
	24OReCOlqUvzvoL8NTv2LqG8XBlAFqj7nzfzTF5Sd6gSHotEIYyBwitOARGvQf8IQwVVB5rdQ5Q38
	EPd9AwgRBDzkJ1D4LZZN9XcSg3egXQ9neOmA+8G+e/TOp4hRBEY78Q0ZTR1tYKo1LX6lWCh6rxAU8
	py9C6l6+OzhY2kRhYBcA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaijd-00000007nAP-1Jp0;
	Tue, 08 Dec 2026 00:07:09 +0000
Received: from gloria.sntech.de ([185.11.138.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaijT-00000007n76-1Gzq;
	Tue, 08 Dec 2026 00:07:00 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Transfer-Encoding:Content-Type:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=g4BpRsCrCCl0fKezMXaFKbOYDGd+MCQs0L3GMPx4BnE=; b=AKMgFHt8WA6JZjMZ0/Wkz/1tq4
	MH9nmTHRx6Z250Grx8JDc91lw/zHwAsrzvtOT3pK4dnHFy5rcFXG+nVwFpr7l9qLuWPZLfkmrta70
	mhrrGMIUMaQ8/tXJ5SOz7FwhZkQ14deuqSCM7JZ8Qjj3iu4tJHaKhMhwWVmpGWohMmWE6w89pwbbe
	PhGp9VCyYudF6ywN4rJGsHMjw0y7o/cxP8LAgkmPT/JHE9nJLO3C/NaLh+nc1KdSotrhTg0XonXdX
	l3wkuq29zVEulyoMbJ3LMTtRPmtywpqTPsc0lMN4igyzEPr1GpbZIsWDeWFKkKRVfAoUXddR/CXOG
	ti1RUdmA==;
From: Heiko Stuebner <heiko@sntech.de>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Igor Velkov <iav@iav.lv>
Cc: Heiko Stuebner <heiko@sntech.de>,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] arm64: dts: rockchip: Enable SDR104 on the ODROID-M1 SD card
Date: Tue,  8 Dec 2026 00:41:28 +0100
Message-ID: <179668688575.2247511.12668320693176394319.b4-ty@b4>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261113-odroid-m1-sdr104-v2-1-1a1611fc4cbf@iav.lv>
References: <20261113-odroid-m1-sdr104-v2-1-1a1611fc4cbf@iav.lv>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_160659_351884_996A9EB6 
X-CRM114-Status: GOOD (  11.11  )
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Fri, 13 Nov 2026 21:20:52 +0000, Igor Velkov wrote:
> The SD card already switches to 1.8 V, but only SDR50 is described, and
> clk_sdmmc0 on RK3568 is a mux without a divider: dw_mmc-rockchip asks
> it for twice the card clock, 200 MHz for SDR50, the mux rounds down to
> the 100 MHz parent and the card runs at 50 MHz.
> 
> Describe SDR104 as well. With the 150 MHz max-frequency from
> rk356x-base.dtsi the clock comes from the 300 MHz parent and the card
> runs at 150 MHz. Hardkernel's vendor kernel already uses sd-uhs-sdr104
> on this board. With a SanDisk 128 GB card, direct read goes from
> 22 MB/s to 58-64 MB/s and direct write from 20 MB/s to 47-50 MB/s.
> 
> [...]

Applied, thanks!

[1/1] arm64: dts: rockchip: Enable SDR104 on the ODROID-M1 SD card
      commit: ef7231fb334a1d4a0e75b1a7ad0c805df695f170

Best regards,
-- 
Heiko Stuebner <heiko@sntech.de>

