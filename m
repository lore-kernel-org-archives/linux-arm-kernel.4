Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0392D606A331
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 19:22:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yiYxwnmu;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kAbVDCvh
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=HXxkb13ap4PMRWSceetpsVw6Y2Hdrv47OFoywAJivLE=; b=yiYxwnmuTQpm+3
	LYUkmNN/VyWqJU4/z0GPRDiRZw7cgs7EgfDYfPiBZbwHNvFApwSW5Jsbw3/Mef29NsDNMXdA7RSfR
	mg54OVrMmcrqpN+wJN3FE4nxn6gOnPUsw3ayXdeQYuGtkQ79JG2HpychSIdaPTHuUzofck32Jpod3
	82cGWZLCLNU3uIEShh8zq5ppTX6BvRI0J8z1seKpqNwvlx709ayU2SDRJOxY/yeJZtUoiqT8t2X6E
	SSiEPelxsaIc4SdQ/+jotA+qyEaOCrDOtZ4FtkmZ1+z0ua/MeyA/prGI4c8UQrf3N9YBEJWZlJpD2
	VHTLpGO+o7q4nYtRw4jw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYR9w-00000008ouk-0K3R;
	Tue, 01 Dec 2026 16:56:52 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYR9u-00000008otn-03Jj
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 16:56:50 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 5873440178;
	Tue,  1 Dec 2026 16:56:49 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA2B61F00897;
	Tue,  1 Dec 2026 16:56:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796144209;
	bh=HXxkb13ap4PMRWSceetpsVw6Y2Hdrv47OFoywAJivLE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kAbVDCvhATpioMJnX4lFHH/1enwEanD5AfOnvmjV9itlhrEPql2PKL+mez9fyxKMh
	 edznH6tqfy330c/XABh4B2FFfLIPsRpuaJVTq+5jc9drSTMzUfFq/aubdjsEDnlqi7
	 oneELhqxlwiR4YVMgw7IX0U2HBYr6BGOG6W6P+0r3+/dD/phL7TZYU6x3emyQEvgDa
	 Iji5GWiAdhG+fCjiw5fbD6YiYijedsWT0a35gGQuv2mqa08pRM/m5un6d5OThfLx9c
	 R/a8qB4W1ljZS/uc3Zd5AVi4THpk3k/NouXWM/52mBsE/e+pmXj1y4K/3MhJCv1Vbu
	 sSzp98U1zxbSg==
From: Sudeep Holla <sudeep.holla@kernel.org>
To: linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	arm-scmi@vger.kernel.org,
	Cristian Marussi <cristian.marussi@arm.com>
Cc: Sudeep Holla <sudeep.holla@kernel.org>,
	Sudeep Holla <sudeep.holla@arm.com>,
	philip.radford@arm.com,
	tanure@linux.com
Subject: Re: [RFC PATCH v2] firmware: arm_scmi: quirk: Allow CLOCK_ATTRIBUTES with missing latency
Date: Tue,  1 Dec 2026 16:56:43 +0000
Message-ID: <179614406498.2691031.6291895284692435480.b4-ty@b4>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261129193702.3730319-1-cristian.marussi@arm.com>
References: <20261129193702.3730319-1-cristian.marussi@arm.com>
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Sudeep Holla <sudeep.holla@arm.com>

On Sun, 29 Nov 2026 19:37:02 +0000, Cristian Marussi wrote:
> Allow for out-of-spec CLOCK_ATTRIBUTES replies with missing latency field.

Applied to sudeep.holla/linux (for-next/arm_fw/updates), thanks!

[1/1] firmware: arm_scmi: quirk: Allow CLOCK_ATTRIBUTES with missing latency
      https://git.kernel.org/sudeep.holla/c/37032253839a
-- 
Regards,
Sudeep


