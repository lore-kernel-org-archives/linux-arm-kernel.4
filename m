Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0072606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 03:42:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=o/U0Tt6X;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=AcH3NJ2C
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=s6otI8ahxr6fWLXM1cQjry9o38GSpsR133CcK0SNa2Q=; b=o/U0Tt6XSi8NIe
	x5JTchr6nD7vC2uPqWYyV9KojLqWQljgkYzDDd5y2Kfm+tta3TfeYYQCmVA2FhtU8rEH1M6HE+Q4L
	iSckWFVc2ygwKOMMBW5u1alPpLWf6lnFkFIfx6bN/b1KrSGCsAa/6Kfq7pyHDZnjKaZwrKIXuEd6d
	A/AkZbS7uCacN6u0XYfvUiJg4n2W1FPJa1hsSMrBdsvz1urMk7kM5uCiK4j7AqGa1RHbskNdR17F2
	KI/QPxeJVZJWZ1ulIssKrSDY5ORNV2IbiSy+2W9B0DFq+8Mr/9gPhhin1VShlgbtfXo9w4EB7wY2S
	QLedx6wreMGDdAIXNoBg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXsHH-000000039Sh-4Aq3;
	Mon, 30 Nov 2026 03:42:07 +0000
Received: from out30-110.freemail.mail.aliyun.com ([115.124.30.110])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXsHF-000000039P7-00zv
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 03:42:07 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1796010119; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=s6otI8ahxr6fWLXM1cQjry9o38GSpsR133CcK0SNa2Q=;
	b=AcH3NJ2Cnu4uv0adRbfS91N+JqLxQkDzXcH4qE9GYBbGZlFKJR72RUFwBDjgihiIg8CQIT4i/NeIfFB7j6qD/je4mL8TLyeBM/vpTfKqy1HJG670pKP6Ci7i2xq4/uhPX54E35sUlp3q/heKAWJIABHYZmWRG+PxWG+kiTFS0aI=
X-Alimail-AntiSpam: AC=PASS;BC=-1|-1;BR=01201311R191e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam011083073210;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=30;SR=0;TI=SMTPD_---0XFeJH9z_1796010108;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XFeJH9z_1796010108 cluster:ay36)
          by smtp.aliyun-inc.com;
          Mon, 30 Nov 2026 11:41:57 +0800
From: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
To: tianruidong@linux.alibaba.com
Cc: catalin.marinas@arm.com,
	will@kernel.org,
	rafael@kernel.org,
	tony.luck@intel.com,
	guohanjun@huawei.com,
	mchehab@kernel.org,
	xueshuai@linux.alibaba.com,
	tongtiangen@huawei.com,
	james.morse@arm.com,
	robin.murphy@arm.com,
	andreyknvl@gmail.com,
	dvyukov@google.com,
	vincenzo.frascino@arm.com,
	mpe@ellerman.id.au,
	npiggin@gmail.com,
	ryabinin.a.a@gmail.com,
	glider@google.com,
	christophe.leroy@csgroup.eu,
	aneesh.kumar@kernel.org,
	naveen.n.rao@linux.ibm.com,
	tglx@linutronix.de,
	mingo@redhat.com,
	ashok.raj@oss.qualcomm.com,
	nikumbh.adi@gmail.com,
	linux-arm-kernel@lists.infradead.org,
	linux-mm@kvack.org,
	linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	kasan-dev@googlegroups.com
Subject: Re: [PATCH v15 0/8] arm64: add ARCH_HAS_COPY_MC support
Date: Mon, 30 Nov 2026 11:41:45 +0800
Message-ID: <20261130034145.3949645-1-jiangtianfeng@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260618092124.3901230-1-tianruidong@linux.alibaba.com>
References: <20260618092124.3901230-1-tianruidong@linux.alibaba.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_194205_613751_B17D0E42 
X-CRM114-Status: GOOD (  10.36  )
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
X-Spam-Status: No, score=-16.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Ruidong,

On Thu, 18 Jun 2026, Ruidong Tian wrote:
> This series continues Tong Tiangen's work on arm64 ARCH_HAS_COPY_MC
> support. We encounter the same problem, and from a forward-looking
> perspective, large-memory ARM machines will suffer more from this class
> of issues, which motivates us to push this feature upstream.

Are you still planning to respin this series?

I would like to help move it forward. Ashok's July 2 comments appear to
need addressing in the next version:

- Patch 5/9: satisfy the tree-wide caller audit condition attached to
  Ashok's Reviewed-by for the highpage return value change.
- Patch 6/9: address the ACPI_APEI_SEA Kconfig dependency, MOPS
  documentation, build and fixup issues, MTE failure state, and poison
  queue/offline ordering.

There is also Adi's non-APEI copy_mc_to_kernel() patch:

  https://lore.kernel.org/all/20261028045028.72644-1-nikumbh.adi@gmail.com/

It conflicts with v15, but Adi has offered to rework it on top of your
series. So far it appears to have only automated review, not maintainer
acceptance. Would the maintainers prefer non-APEI recovery to remain a
separate follow-up, or should its requirements be considered in the next
version of this series?

If you are already preparing v16, I can help with review, the caller
audit, and build/KUnit coverage. If not, would you be open to me assisting
with a respin? Any such respin should preserve the original authorship and
existing tags whose conditions still hold, while major rewrites should
receive fresh review. The per-version changes and review history should be
documented in the cover letter.

Best regards,
Jiangtian

