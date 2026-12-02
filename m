Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2BA7606A325
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 14:22:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=X2JG1WBA;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TTRc/5eL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=E7bfMJLwUfptwnwhSHEOREfRGkG/qNFj7O4w93dv5Vg=; b=X2JG1WBAhlC5pszYG+yij/5xO+
	ZTkYJdsvGqzImQWLA2ZyOcrNGeThy53BT9w8KxpffFdwbUuaHdTgwwhearXkYG7duFTmkqG+U+dgD
	JzHxmFQUnU8O/pn4UmLNkwlnGzQItzzurHaK6K4Hilvi4ta2XnB3ooEx7WXUuwx8X/ZrYTFif9dun
	HcC1zgrJJqDGGL9cRpE3+zehrcKz5VWMvfa7l3XNIE6CzbEWB4aM/8eVS4owrJIMVughi99BvRrEB
	lDSp1v9h1LDpr8JGTH2V1RL3GN89GmVoQTg8ltcKuBt7q+aCYaTz7XMK4UqrZ/tjjUcS3Ps39PFlF
	N/e9bhvw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYlDd-0000000Bjid-3Am5;
	Wed, 02 Dec 2026 14:22:01 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYlDb-0000000Bjhd-3vqX;
	Wed, 02 Dec 2026 14:21:59 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 79DCF40BBF;
	Wed,  2 Dec 2026 14:21:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F7EF1F00896;
	Wed,  2 Dec 2026 14:21:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796221319;
	bh=E7bfMJLwUfptwnwhSHEOREfRGkG/qNFj7O4w93dv5Vg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=TTRc/5eLom2Y/7EGjDJvY+ypnoWSEa3pz83WJkIrnbnxE1DYV90+p77LfIYEbM5mo
	 wMaIjiMxkfcLfqhswUJO4LRpMRev0Tl/sw4TmsJVY7sqcOjYlQKJZJuMHaelVagSSy
	 gPpyYmmQ6Ka0RJKZmO6ObdhL3LCH0OSWIJJFRTWtU3jY3fiA/tK5TtP+N9h5w9TIAt
	 kEIDfVDvN0t1LIIdElfj16TcyJTJNiSbu7L8vPEjcnebK6AstDELPOmPBDqHsSzNuB
	 MKzQvSRwbHYwrT6GtNuf9yxMWnuWz7f/0jEwxIVgMcapfv0sG6yi333DoiX2mMI+uz
	 oVLA9C68/PSSQ==
Date: Wed, 2 Dec 2026 14:21:50 +0000
From: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
To: Eric Curtin <ericcurtin17@gmail.com>
Cc: linux-arm-kernel@lists.infradead.org, 
	Eric Curtin <eric.curtin@docker.com>, Ryan Roberts <ryan.roberts@arm.com>, 
	Andrew Morton <akpm@linux-foundation.org>, Anshuman Khandual <anshuman.khandual@arm.com>, 
	Ard Biesheuvel <ardb@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>, 
	"David Hildenbrand (Arm)" <david@kernel.org>, Greg Marsden <greg.marsden@oracle.com>, 
	Ivan Ivanov <ivan.ivanov@suse.com>, Kalesh Singh <kaleshsingh@google.com>, 
	Marc Zyngier <maz@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
	Matthias Brugger <mbrugger@suse.com>, Miroslav Benes <mbenes@suse.cz>, Will Deacon <will@kernel.org>, 
	Vlastimil Babka <vbabka@suse.cz>, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, Guo Ren <guoren@kernel.org>, 
	linux-riscv@lists.infradead.org, bpf@vger.kernel.org, linux-csky@vger.kernel.org
Subject: Re: [RFC PATCH v2 00/43] Boot-time page size selection for arm64
 (core)
Message-ID: <axApRCAN3QUHmEUA@gremlin>
References: <20261201015240.1017259-1-ericcurtin17@gmail.com>
 <aw6dC1gQL9qK9LDK@gremlin>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <aw6dC1gQL9qK9LDK@gremlin>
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

FYI Andrew, David:

For the whole series, or any resends of the same stuff from this person:

Nacked-by: Lorenzo Stoakes <ljs@kernel.org>

--
Cheers, Lorenzo

