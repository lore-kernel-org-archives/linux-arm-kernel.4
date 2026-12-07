Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2922660A2619
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 23:19:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1ual4Bfk;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CnqkOv63
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=UePeS4IexUoz2JaDhsgkQmLyN8MwCHHRkZkv7BJXink=; b=1ual4BfkNowqnB
	UspjJfnDTf0rHny7OpA9TyDWUUg15zb1QXD0urUe5TrbccD5jTy80WmaMjHPbsIym3RzUzzysbIUu
	tlcW0Vu5EvjYwGZpbHrYDchZLbOjo/fasKa2QQJt2smefoO67ZJpqqo1199/aZ1WZT1L6lNread8l
	dReb8uXgMVfC9wxZH9aJo62hWoT0apamCVUrWM955lIeGuAE4m85JLmaLPiUFb76jPBEhLafK+lW5
	1q0Dshmsj6gNMD8nzy9M2LIwhGzMFGzxFweA6jgNf/KAOSfzerTFRfpkVlMgJcdGbEN8L+4gH6lW6
	KFrbS/K3lO2lsJ8L4y2Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xahzA-00000007ipI-487J;
	Mon, 07 Dec 2026 23:19:09 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xahz9-00000007ipC-0Cpy
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 23:19:07 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id E4E5244976;
	Mon,  7 Dec 2026 23:19:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 84F4B1F00A06;
	Mon,  7 Dec 2026 23:19:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796685545;
	bh=UePeS4IexUoz2JaDhsgkQmLyN8MwCHHRkZkv7BJXink=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CnqkOv63hkOuDYwRkf6MXI3eteOtKDcDQeQ8dJu4gFktMwjKWsn5BOdUob/ScSp+3
	 Op5RiP/tRwr9OjRRw51jpS0TzBh0c1NM4sbOgCciORYsfW9bNOIrGct1Xhm9hhk2Cp
	 Tq6Ai0fB3vwsYbjRrIiug/Dx4saWowAkg4bkDpKLY7YELsXpkN3jz7Ls5PazZ/nX8o
	 xKJOGKlcwUR5Vjq90SJPBXOdKyQErlzJ/0rwybdb+9wqI8HvdgxeFPeeeUAEE6fwsd
	 Og0sePTmkb8KrD8U/m1QGdZL34CQAOcghTaOFYeLGdZu+ClNcWRM6p9x67HVKr2ErG
	 nXa7F8jRqKiyA==
From: Bjorn Andersson <andersson@kernel.org>
To: konradybcio@kernel.org,
	Joonhoe Kim <26rote@gmail.com>
Cc: suzuki.poulose@arm.com,
	mike.leach@arm.com,
	james.clark@linaro.org,
	leo.yan@arm.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	jinlong.mao@oss.qualcomm.com,
	tao.zhang@oss.qualcomm.com,
	jie.gan@oss.qualcomm.com,
	jingyi.wang@oss.qualcomm.com,
	abelvesa@kernel.org,
	linux-arm-msm@vger.kernel.org,
	coresight@lists.linaro.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] arm64: dts: qcom: kaanapali: Mark the DCC TPDM as failed
Date: Mon,  7 Dec 2026 17:18:41 -0600
Message-ID: <179668553333.339392.17225658739919980028.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204202341.1456-1-26rote@gmail.com>
References: <20261204202341.1456-1-26rote@gmail.com>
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Sat, 05 Dec 2026 05:23:41 +0900, Joonhoe Kim wrote:
> On the Lenovo Y700 Gen 5 (TB323FU) with recent firmware, reading the
> CoreSight ID registers of the DCC TPDM at 0x10003000 hangs the bus. The
> AMBA bus reads them to match a driver, so the boot stops there and the
> watchdog resets the board. Older firmware on the same device allows the
> read and returns 0x001f0e04.
> 
> Set status = "fail", as shikra.dtsi does for its DCC TPDM, so no AMBA
> device is created for it. Boards whose firmware allows the access can
> set it to "okay".
> 
> [...]

Applied, thanks!

[1/1] arm64: dts: qcom: kaanapali: Mark the DCC TPDM as failed
      commit: 6e58db6893b4625ed360e79c9d05c69a40a5561f

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>

