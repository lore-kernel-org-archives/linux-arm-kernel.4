Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4292D606A68C
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 19:17:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UTgKIc2f;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l8rydnSV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=52hchswAo65qlhYe4LZZnSoiakA8uFU3ctPUqKuUHsQ=; b=UTgKIc2fG2Lfd2
	eGG4Hxr49yfTgy0lX/xrBfFu5AHuKWzmF0nzDO2ymxBaFJ8dwtowa9adDjeF6lf5Mz8BbzDrygNJ8
	60YyCnaQtx6V3BIzmaUacuelE5ixg0m8CM45foXOmuogpLMa3f1/7GoFttrCyQPhY5yw+ED7zyDbd
	KTpkCmgE3vaWq+DrDoaZwyrhqaTfSd2rhay2Grw5NcVaxHhft4/I++W6QIF5MZFXEfKzxYf3SOS61
	lnAs1eU9kXyvEuZyQBlIwMA3IAwrO+1zOCJWht9dQK5K9jhJqicAImeoTg/Smy08qzQyi3aY9gDGj
	1kIPJGGvorPAs5HibRng==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZCIu-0000000FjAo-0Emd;
	Thu, 03 Dec 2026 19:17:16 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZCIs-0000000FjA5-2270
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 19:17:14 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id B511F429CD;
	Thu,  3 Dec 2026 19:17:13 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6EF811F00936;
	Thu,  3 Dec 2026 19:17:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796325433;
	bh=52hchswAo65qlhYe4LZZnSoiakA8uFU3ctPUqKuUHsQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=l8rydnSVAOY8ybqz6DtEDgStGtXjfmJf6ERQ1IR9+aYxOb7QY9WdOF8rwUAYYp0aC
	 9LSpktKoi6eN3auY/oT/CtNyQUVjSvRmhOmiRWemv+pW/5ZS/kfP3otJRnazILfjCj
	 omnKSX9n7JUYx6oK7j4zsWaSdI71Eb4TaRIOqOjGPh9hOktlQIR2gfc6hiNpeIYFs8
	 9GSOGCWlKpGTd/nm5bqduD2G5SuHOaft9ztdU47S+4NgSiIvO5mM5tw/3MnbJ2SEPe
	 GLVTninfRRJofI5Isi/mamDUj10oUR1ahbQhqyrSY214E71Fthz6i8wOp3JYTZu87F
	 SaJZaTVHnyY3Q==
From: Oliver Upton <oupton@kernel.org>
To: maz@kernel.org,
	kvmarm@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	Vincent Donnefort <vdonnefort@google.com>
Cc: Oliver Upton <oupton@kernel.org>,
	joey.gouly@arm.com,
	seiden@linux.ibm.com,
	suzuki.poulose@arm.com,
	yuzenghui@huawei.com,
	catalin.marinas@arm.com,
	will@kernel.org,
	kernel-team@android.com,
	fuad.tabba@linux.dev,
	qperret@google.com
Subject: Re: [PATCH v2 0/5] KVM: arm64: pkvm: Extend hypervisor entering tracing reasons
Date: Thu,  3 Dec 2026 11:17:10 -0800
Message-ID: <179632542469.3552036.7290238768801470399.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261104140612.137869-1-vdonnefort@google.com>
References: <20261104140612.137869-1-vdonnefort@google.com>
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

On Wed, 04 Nov 2026 14:06:07 +0000, Vincent Donnefort wrote:
> This series makes the hyp_enter event more detailed by adding a "from="
> field and by using the ESR class when relevant. This is interesting for
> example to know when the guest has exited for an HVC.
> 
> Speaking of HVCs, protected VMs issue an HVC to share memory with the
> host. Without this memory sharing, it is impossible to get logs. So if
> for any reason it fails, debugging is quite cumbersome. Add a specific
> guest_hvc event that will give even more details than hyp_enter
> provides.
> 
> [...]

Applied to next, thanks!

[1/5] KVM: arm64: Add missing exception classes to kvm_arm_exception_class
      https://git.kernel.org/kvmarm/kvmarm/c/a5ae562e4ca5
[2/5] KVM: arm64: Use HYP_REASON_ERET_HOST on trace_hyp_exit from PSCI_CPU_ON
      https://git.kernel.org/kvmarm/kvmarm/c/dae4367bd9a1
[3/5] KVM: arm64: Add ESR class to the hyp_enter hyp event
      https://git.kernel.org/kvmarm/kvmarm/c/54570d08cc29
[4/5] KVM: arm64: Add guest_hvc hyp event
      https://git.kernel.org/kvmarm/kvmarm/c/172bf4e12f61
[5/5] KVM: arm64: Add host_hvc hyp event
      https://git.kernel.org/kvmarm/kvmarm/c/faa023639b95

--
Best,
Oliver

