Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 262CA606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 20:21:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2kK5Pnxl;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=IJYiMuXN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=RQGO0ZSNeypvh1nMYobWprLzNCzis4XUYxJk3y50/S0=; b=2kK5Pnxlv4YX+s
	dvk+qcbZKSAHz8hS83sWrJF7RhH0iRZ2vnbTBVxU7C5OoKG5Z3pVJPIHTY1hL4GfelOkjAiXsaZz8
	I9AeD7by+2xwbloRdo3WYeu4dKA23/fwRWRcN8oXjn/GhjydB8lvND4wCfSrCxK5WBoxc4aty6NcR
	9nOqznGntQbpBJd7BbkyGWBR7LThmy2UvVYrzhPdgKQCmmmqLPAJ7lSdXA0djwVJ1cbHdiZ6zpP3y
	A4QZs2JyRJJS40zgsLoWqvKoP2hGqoE+LMRvM4LLh0FKX4vXdIodwWVPgYuN3N53CL+tizJ9ero0t
	qJ3NX5mMsrfrxdvEZijw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdZ1M-0000000BXpl-1Ctb;
	Tue, 15 Dec 2026 20:21:12 +0000
Received: from out-66.mta0.migadu.com ([2001:41d0:1004:224b::42] helo=mta0.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdZ1I-0000000BXp9-169Q
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 20:21:11 +0000
X-Envelope-To: linux-arm-kernel@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=t4qiYxl7uBSxs71/PccU+vQcrdW6JpdHYiLZ95ULMJo=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797366063; v=1; x=1797970863;
 b=IJYiMuXNdKWLQHK9xOWqyxqAQL2bppFyrgM33ScRL5+CYQ1XLYc9PnwlRFICPWP6hwSdYsa0
 UB8n/JphBPmYKeGDzmzXEgCr/B1vOaP0QRiOg79wLKuRduYrXbCRN8lB2Oj0k5Bb62vy5Lzt+Bz
 jXL3407MVKPgDazjk0Tf6p5M=
X-Envelope-To: linux-arm-kernel@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 4df47c93b372b4e5;
	Tue, 15 Dec 2026 20:21:03 +0000
X-Mizu-Trace-ID: 4df47c93b372b4e5
X-Migadu-Flow: FLOW_OUT
From: Fuad Tabba <fuad.tabba@linux.dev>
To: Mark Brown <broonie@kernel.org>
Cc: Will Deacon <will@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Shuah Khan <shuah@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	kernel-team@android.com,
	Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kselftest@vger.kernel.org,
	Fuad Tabba <tabba@google.com>
Subject: Re: [PATCH v2 00/11] kselftest/arm64: Add coverage of interactions with KVM to fp-stress
Date: Tue, 15 Dec 2026 20:21:00 +0000
Message-ID: <20261215202100.1264462-1-fuad.tabba@linux.dev>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <6b0178c3-f455-4417-bf55-2a225c7c8788@sirena.org.uk>
References: <20261105-arm64-fp-stress-kvm-v2-0-81a5172468f0@kernel.org> <179710104258.2795047.9674963313956268958.b4-ty@kernel.org> <6b0178c3-f455-4417-bf55-2a225c7c8788@sirena.org.uk>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_122109_450150_5389FA11 
X-CRM114-Status: GOOD (  29.82  )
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
X-Spam-Status: No, score=-10.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 14 Dec 2026 01:50:20 +0000, Mark Brown <broonie@kernel.org> wrote:
> On Sun, Dec 13, 2026 at 01:22:37PM +0000, Will Deacon wrote:
>
> > I think kvm already has selftests with a harness for running guest code,
> > so it feels like we should probably leverage that for the actual
> > fp-stress extensions. It would be good to hear from the KVM folks (esp
> > Fuad), either way.
>
> I did consider this, and did actually try that way a while back.  In
> general my experience with selftests referencing code from other
> selftest suites has been that it's a relatively frequent source of
> breakage, the typical pattern is that the tree being referenced will
> make some change and not check their dependencies (or not check them in
> all configurations) leaving things broken for a while and/or making work
> for their dependencies.  That tends to bias me towards wanting a strong
> positive motivation for linking two suites.  The selftests build system
> doesn't provide much support for this either, and KVM builds it's
> selftests in a slightly unusual way too.

I tried porting fp-stress-vmm to the KVM selftest library, with the
magic of AI, to see what it would involve. I think the library is the
better place for it, but it's not straightforward, as Mark noted. Other
suites can't build against the library, since it doesn't have an
equivalent of libcgroup.mk, so fp-stress would have to run a binary
built under kvm/.

> In this specific case the actual KVM interfacing is fairly minimal and
> is a bit disjoint from what the KVM tests are trying to accomplish.
> They want to run some guest code embedded in the test program and then
> return to the host, typically with some interaction between VMM code and
> guest.  This wants to run guest code from a separate binary that ideally
> doesn't interact with anything outside itself until the host gets bored
> and kills it.  It felt like it'd be a lot more work to bring the
> fp-stress loads into a model where they play nicely with the KVM
> selftests framework, and I think you'd still end up with something that
> looks a bit weird compared to other users of that library.  There is
> duplication but I'm not sure it's in things that are likely to change
> much, and the effort in bringing the two existing sets of code together
> just didn't seem worth it.

The port is about half the size, and it runs the guest images as they
are. I had to work around the library's constructor, which prints to
stdout and creates a VM before main() runs, but with that it passes
fp-stress on QEMU, EL2 guests included.

In this series, the duplication already isn't free. The IPA size is one
place where the two differ (see my reply to patch 8). If other suites
could build against the library, moving the VMM to it should be easy
(famous last words).

FWIW, I tested this series on QEMU (VHE, NV and pKVM hosts) and on an
Apple M4 (pKVM).

Cheers,
/fuad

