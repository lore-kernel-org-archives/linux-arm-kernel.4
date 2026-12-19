Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DFD4606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 05:15:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=pV8Cg6dv;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=QepGwQel
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Vimrky1ieAARjSIWiTsFwb/IbyVL0svlDgTZCWeDtS4=; b=pV8Cg6dvIFGAQ+
	aoqlrDknfJQ0Czcda+CASt6ghwIher6UgrAz3FnOPQPgM9lvR67bTbZywcRBsaPsxYQcIS4pd9vFW
	BRxm6fTl2EO8ZyoexnAluaIJ/spbUJ2BkIyxuKWa2AJHbQlkqfxSAvxoucEHoikSliMEssJW5RZbp
	ZWlwKXKoDN7eg/GF536cQrgJCAV5poD1Zw+zy/Piak03/CGh2FmhJAKe/vKCHzP4mfGCi2q/lH3an
	39rolqL9B6hNlMEQfpXb+3KlxP/Oyt0EKdzTzySEOeiF9+8/F5EZBaUF3pE0Vogo7qA9veWNh/Sg4
	2L4PqLKu3ABEDf64WxYw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xemmS-0000000453I-1dPk;
	Sat, 19 Dec 2026 05:14:52 +0000
Received: from out30-113.freemail.mail.aliyun.com ([115.124.30.113])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xemmP-0000000452R-2clL
	for linux-arm-kernel@lists.infradead.org;
	Sat, 19 Dec 2026 05:14:51 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797657280; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=Vimrky1ieAARjSIWiTsFwb/IbyVL0svlDgTZCWeDtS4=;
	b=QepGwQelNAZLLo6eV/H49kQxT4exZpujCIiuzqiYKzxN20hA7YCl4W3eZ11zfnTxAk8ay9suGf4dR+7PCxQFr2WhMPLv7/MFhbeZtSnWxiriiHobICfBB3XA3wpFUUivCCKbefxVO3a0LMSeAGayMA2B/8burHHvgf8nxpB6zAw=
X-Alimail-AntiSpam: AC=PASS;BC=-1|-1;BR=01201311R141e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033037033178;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=7;SR=0;TI=SMTPD_---0XHg5lpx_1797657266;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XHg5lpx_1797657266 cluster:ay36)
          by smtp.aliyun-inc.com;
          Sat, 19 Dec 2026 13:14:36 +0800
From: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
To: ben.horgan@arm.com
Cc: james.morse@arm.com,
	reinette.chatre@intel.com,
	fenghuay@nvidia.com,
	catalin.marinas@arm.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] arm_mpam: Clean up monitor after CSU NRDY probe
Date: Sat, 19 Dec 2026 13:14:26 +0800
Message-ID: <20261219051426.3287220-1-jiangtianfeng@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <ce804404-6f9b-400c-b959-801a627ff52c@arm.com>
References: <ce804404-6f9b-400c-b959-801a627ff52c@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_211449_964908_D1EA86DF 
X-CRM114-Status: GOOD (  10.14  )
X-Spam-Score: -17.6 (-----------------)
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Ben,

On 18/12/2026 09:41, Ben Horgan wrote:
> I don't see any real problem. If the mpam_read/write_monsel_reg() calls fail
> then a problem has happened in the MPAM-Fb transport and MPAM will be in the
> process of being disabled and so worrying about the state we're leaving a
> monitor in seems mute as we likely can't even change its state anymore. Am I
> missing something?

You're right that cleanup after an MPAM-Fb failure is not a useful
motivation for this patch.

I also re-checked the successful probe path. A later read can match the
probe's monitor configuration and therefore skip reconfiguration, but that
is still the same PARTID/PMG measurement context. I have not demonstrated
an incorrect value or a stuck NRDY state, so the bug claim in this patch is
not sufficiently supported.

I'll park the patch rather than ask you to review an unproven failure mode.
If I obtain concrete evidence of incorrect behavior, I'll come back with a
smaller successful-probe-only change.

Thanks,
Jiangtian

