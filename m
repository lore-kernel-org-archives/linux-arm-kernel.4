Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A464C606A338
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 20 Dec 2026 09:05:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sogYwny8;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FWZ8TaSn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Message-Id:Date:Subject:
	From:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=v1e+vRkkaYRh+Nv+i78slosYpB8GwLgqmu5cwiexMKo=; b=sogYwny8VXEJASilPMJunkR46s
	FsBuYyhEQiXlbB6dz/bdp0FXeWJlCW61EISZNTHn4VAD7VGyJZe2MQD9xwJVC1h3QMdQLLG1Q4huk
	BvxsO9396W5pcpZuFbQ+PDw7el6dulHW08JWxJZvg3roTgSnCQahB7L/JQ7+0WFRgRjA/dnY/+Z9v
	eYL656viuQs4wI7ASLvJgWy39kASZdrO+gLk4N+WLqiEvfRa3MRIdiv9upEhKh5YnJF9TpHm3Rz3M
	r6j64KSNnfuTEj+bfB8L7ydvYJ44j4vocffq1IdhbK5RUE1HmPu31FOKvZQdiqUKq7bSU1vo8TonN
	0tVWxJog==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfCr2-00000005sxq-2vsk;
	Sun, 20 Dec 2026 09:05:20 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfCr1-00000005sxG-1bmS
	for linux-arm-kernel@lists.infradead.org;
	Sun, 20 Dec 2026 09:05:19 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C0E8C40F2D;
	Sun, 20 Dec 2026 09:05:18 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797757518;
	b=GFWCEW0FTkGzg1eKsYnMjyo9ps/5iJzsY1VAm5LJbsjHSBwaDsK0NDCjvfZbbQRfCruT
	 yXpNFvAygw3a8A7DZ8+2p+3t69MXJB1TOBbHxGeevArF4jUGEJPXfYw9xPLSo1ncMAKX8
	 IkmV+n6oRHdo7XfgLwR/J+mCMpfrd9nA+dIjjYCDichcBhq80vf+mWumlH2CgAcLHv/gF
	 A9Ek2zOBRyvUIpmJjKmvqN7uMqoMw9+niHGWAd00fH4D6X7oHgMPne8SaHBjj87FNP7tx
	 af/PTgKX27v3NHd7Pw0hu4mLvRdqylqLQZA6xO6kAG24GaEtaQUF+UtyqOrGp4mS2Nw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797757518;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=v1e+vRkkaYRh+Nv+i78slosYpB8GwLgqmu5cwiexMKo=;
	b=nvqjOMEun+fGG9oNNzZti8tT+h+2CnkYFGNShXVRgymKvN86HNr5ivXxMAjmtaGw4xPx
	 uHNXFVCZsaInk0riTDjxv5PQzCRS3yfglC3Zl1ty7aqIGXpdh2AT0fSinmLiYp42+ny+D
	 2WRDfxfmDU2NqphOB5yJQ2ahfTcKjc4nRf40hnWPtZzhO0EMusgSxORc+PpxPDZKSx8GE
	 i7SfYlNl3VCTxzoqthYmGLxxOmsPgKXQRchK++4UXIgexB4on06GjoB4MlgKs6X/cal2V
	 E1UTTzvBGXfZjRFPXCA5hxmTxdUvh3G+kKO4JYppkO2h8PWE06JEWaxW+FuLSVfWpug==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 220631F000D9;
	Sun, 20 Dec 2026 09:05:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797757518;
	bh=v1e+vRkkaYRh+Nv+i78slosYpB8GwLgqmu5cwiexMKo=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=FWZ8TaSnLUVnJHVkrx4I/wOxKdbuAyUp2/ZEVMvw4yheWQgvzZ18xM2uBKJG3JFDa
	 KbcMsSHXf1lpCuRFR7lhx5GOvXlZ+myECA8Ibx0jLw9/2gojIR+mQXgcT9kylsvrUP
	 gj3QcDXlNA+jI83PPAS0IwBr0JFr94vt5MinIiy8HU6wigGClWwPlNkDmmIk/wke7F
	 xXJ7gDqDjwh7vtp1oNA/FzOeIHNZaR1U7HA6So69LAIEL7wGVkW93aV7Mksm9tjaNm
	 sDaMjROKTU+Dapl94CPFMcoZ50FT/AMedMs/KGD6BTKOLbbcRyELKDAL5s9eWIiM+i
	 pVBDvQD7jhuRQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A331155BE5;
	Sun, 20 Dec 2026 09:05:17 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Subject: [PATCH 0/3] clk: samsung: exynos7: Keep PERIC clocks on and expose
 MCT and AUD
Date: Sun, 20 Dec 2026 09:05:16 +0000
Message-Id: <20261220-clk-exynos7-peric-mct-aud-v1-0-a3b2fd8d6c1c@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/y2Nyw6CMBBFf4XM2kmgFor8imHRTgetysO2GAzh3
 63i8iT33LNCYO84QJOt4PnlghuHBMUhA7rq4cLobGIQuagKIXKkxx15eQ9jUDgll7CniHq2aE2
 lDdHJlIYh+ZPnzi2/73O7c5jNjSl+D/8Lz885ReM+A6MDI41972KT5SQMKVaqq7VM9dJWVh+Vz
 mWdqGNlrTQsJLTb9gGVfylUyQAAAA==
X-Change-ID: 20261220-clk-exynos7-peric-mct-aud-db6abcc9b5be
To: krzk@kernel.org, bmasney+clk@redhat.com, sboyd@kernel.org, 
 jbrunet+clk@baylibre.com, s.nawrocki@samsung.com, cw00.choi@samsung.com, 
 robh@kernel.org, peter.griffin@linaro.org, conor+dt@kernel.org
Cc: devicetree@vger.kernel.org, alim.akhtar@samsung.com, 
 linux-arm-kernel@lists.infradead.org, linux-clk@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-samsung-soc@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797757516; l=1234;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=AvDissUGOPedCLws+bI3WnBnZfYpXrR4I887iUeIdDs=;
 b=YB7GJFc7mK3peOt4jfuw3AsJ6gJbD88tEiMqiSaypGGIgjNvcoSQ6x2kIe344mi9D4kqkh8U5
 rjE7/8O2VZDAnXInYlOjL7ucckSRRoTvrMf2pFIF10dltfGJdLfN6vn
X-Developer-Key: i=jiangtianyou189@gmail.com; a=ed25519;
 pk=4uLehdKTyYvyZDq7e33C2k5cY7Jo95krjI//yU5NOKo=
X-Endpoint-Received: by B4 Relay for jiangtianyou189@gmail.com/default with
 auth_id=1914
X-Original-From: Jiang Tianyou <jiangtianyou189@gmail.com>
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Reply-To: jiangtianyou189@gmail.com
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	FREEMAIL_REPLYTO_END_DIGIT,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The first patch fixes a last-user clock disable that can prevent
access to the PERIC register banks. It can be applied independently.
The remaining patches expose the MCT gate, AUD UART and the SRAM
controller gate needed alongside ACLK_ADMA for LPASS reset.

OpenAI Codex (GPT-6) assisted with a review of kernel conflicts,
matching, error paths and submission rules, then revised the code,
bindings and commit messages. Checks included git apply, checkpatch,
arm64 W=1 object builds and targeted DT schema validation. These
revisions have not been tested on hardware.

Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
Jiang Tianyou (3):
      clk: samsung: exynos7: Keep the PERIC bus clocks enabled
      dt-bindings: clock: exynos7: Add MCT, AUD UART and SRAM clock IDs
      clk: samsung: exynos7: Expose MCT, AUD UART and SRAM clocks

 drivers/clk/samsung/clk-exynos7.c       | 21 +++++++++++++++++----
 include/dt-bindings/clock/exynos7-clk.h |  8 ++++++--
 2 files changed, 23 insertions(+), 6 deletions(-)
---
base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
change-id: 20261220-clk-exynos7-peric-mct-aud-db6abcc9b5be

Best regards,
--  
Jiang Tianyou <jiangtianyou189@gmail.com>



