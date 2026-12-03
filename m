Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5749606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Thu,  3 Dec 2026 09:49:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=A2e8MRlU;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=rcYJ4QhB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Q3UO5LdwxnkGQb1fXTIojVDvBCSdBDqCm+wdaI9m8I0=; b=A2e8MRlUTU5zyq
	Gi/QPuMMbC0YQCQN7Kq0dTaoH+TDOty5mGQOfp8c32lfOH18un9Dgj6gK2d8suYtBFESZQC+9eVHc
	6iiosCX3HmawDPGTWWCw4EIIEa45Q6z+duYq2Q49TZM/EbPjtp1MwiVOrMGdmeqkvZ06ZuXlZBVEo
	Z9VjtQbHTP/FpuBSyH6VzoV7W/j99F5cP2mU0o9fGuWH81g6MqcBC7I7CSCJNSAZrPXvmObSs9h29
	ZoafQePT8yI3eusxlU+z6if5/jXLIrgZii+ApRhQmvZ9WD7Z3zgWDcz3GpDusvhdYDOEsuD/Hfnbe
	puijmIvcI+pGbyyij10A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ3RH-0000000E3UZ-2Mud;
	Thu, 03 Dec 2026 09:49:19 +0000
Received: from out-51.mta1.migadu.com ([2001:41d0:203:375::33] helo=mta1.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ3RA-0000000E3Q7-3iq0
	for linux-arm-kernel@lists.infradead.org;
	Thu, 03 Dec 2026 09:49:15 +0000
X-Envelope-To: linux-arm-kernel@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=Q3UO5LdwxnkGQb1fXTIojVDvBCSdBDqCm+wdaI9m8I0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796291349; v=1; x=1796896149;
 b=rcYJ4QhB25gU8utWJSS2ItnA1GEyyCjHhLV72vn8YJbdROSYl3fE7Lu5P6qgITxvxrJTi68D
 X0q93cts90tsP/yQ61u4oZUN2bbsz8+3fuMKg1f1T11GYJrI4rvAq+FW276drCM4Ps/micMzpL0
 E04keRj19IWKt9nYxqfwLDLg=
X-Envelope-To: linux-arm-kernel@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id 83b484a540f0c530;
	Thu, 03 Dec 2026 09:49:09 +0000
X-Mizu-Trace-ID: 83b484a540f0c530
X-Migadu-Flow: FLOW_OUT
From: Fuad Tabba <fuad.tabba@linux.dev>
To: Vincent Donnefort <vdonnefort@google.com>
Cc: Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>,
	Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Quentin Perret <qperret@google.com>,
	Martijn Bogaard <martijnbogaard@google.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Fuad Tabba <tabba@google.com>,
	kvmarm@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	kvm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/3] KVM: arm64: Align the pKVM selftest VM's stage-2 PGD
Date: Thu,  3 Dec 2026 09:49:06 +0000
Message-ID: <20261203094907.3727339-2-fuad.tabba@linux.dev>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <axB-9fPGRG6W-XeZ@google.com>
References: <20261105075606.367005-1-fuad.tabba@linux.dev> <20261105075606.367005-3-fuad.tabba@linux.dev> <axB-9fPGRG6W-XeZ@google.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_014913_070389_949FA39E 
X-CRM114-Status: UNSURE (   9.72  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Vincent,

On Wed, 02 Dec 2026 20:26:29 +0000, Vincent Donnefort <vdonnefort@google.com> wrote:
[...]
> I believe the patch from the THPs series where I make this selftest an HVC and
> allocate that memory with __get_free_pages() [1] fixes this issue.
>
> If this one doesn't get backported, perhaps this isn't necessary?

The fix doesn't have to be backported. I'll drop this patch in v3.

Cheers,
/fuad

