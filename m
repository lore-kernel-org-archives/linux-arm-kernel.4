Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69E11606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 13:22:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tt6KSmfT;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ScvwkPum
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:Cc:To:Subject:
	Message-ID:Date:From:In-Reply-To:References:MIME-Version:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=djRi90zJqrTpE1/kmuMRgpynykkKAh9kcb12wouX6yQ=; b=tt6KSmfT1pfTyEXygIYbcZOzq/
	eJJRJbMeEPTVBfEbt7z//Hfq6/N9CYuDjTi5huki5nx7FV888lylqWH1vZGOckQjDPMhic8V621sF
	So/M6146Km/w532MXwn3pUMfhKPWHcKmFnPIm6DkcbXxMaaRg854t4/++/Gd91NQ6XN5FrtdBAOY+
	20MOsa6Go+Db4hJcrxZsA159s9/5vtUxqWA9fJa+0Os9HSc3pJgIslLUApna+I+KXoCAl5UADFYK8
	UeeOJPhFJeYNG2fkknXsEYKpFsynqh4izln9UbiJMNmLUOeHtaimLY+JpkLFnkC3kXDhWd/xoIQnl
	w/Jja0xg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZTF4-00000000NKU-040j;
	Fri, 04 Dec 2026 13:22:26 +0000
Received: from out-124.mta1.migadu.com ([2001:41d0:203:375::7c] helo=mta1.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZTEk-00000000NHl-3oIY
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 13:22:24 +0000
X-Envelope-To: linux-arm-kernel@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=djRi90zJqrTpE1/kmuMRgpynykkKAh9kcb12wouX6yQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796390524; v=1; x=1796995324;
 b=ScvwkPumu1ahAULF/DGT6zGq5tNo99kEHRDmfp5F3dmIBqGlRliUDcWsXHfwJjp7Y+6N/bbe
 uFsil+ca2CDvkiTfAy+Xgin1YxwPn/W0PISi9gFRyV9OrW0UC57QOc4kOV4u6wuc4gid/2B7ltA
 t+jnTdfUCUZlX9JSqfGgUoZA=
X-Envelope-To: linux-arm-kernel@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id be558f15bd5e7f07;
	Fri, 04 Dec 2026 13:22:04 +0000
X-Mizu-Trace-ID: be558f15bd5e7f07
X-Migadu-Flow: FLOW_OUT
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5c144eb2f43so6196e87.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 05:22:02 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGe2ewjdPesCnJvBxyXVqJdVc04cAwg5M8bSTrYVo7a81cF1/UoQL+kReJgyIJghVRE93gwJTF5lrge3YQWZStS@lists.infradead.org
X-Gm-Message-State: APuU4Z/1AsUaiNEk0cyXp06mkT7qdhlr+qTdEYgNe8ehu7SzoWW1jN67
	9A4MrjOOQRWaZGOTMUdAo6xXBFu20tQIzWFi4BqCaaGF/snq5eE4E6fKgql5JEOh0MqG/BNTUp9
	n2HKtNzTrTY7nobBGezcHzdKVySo9YaZlOJf/sZ11
X-Received: by 2002:a05:6512:39d4:b0:5c3:6c15:d7b3 with SMTP id
 2adb3069b0e04-5c38536ac5dmr46010e87.7.1796390522128; Fri, 04 Dec 2026
 05:22:02 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261204115725.45272-1-steven.price@arm.com> <20261204115725.45272-10-steven.price@arm.com>
In-Reply-To: <20261204115725.45272-10-steven.price@arm.com>
From: Fuad Tabba <fuad.tabba@linux.dev>
Date: Fri, 4 Dec 2026 13:21:25 +0000
X-Gmail-Original-Message-ID: <CA+EHjTwcm66yCAQW5OX0af+kVX9Nt_g1G7s17k81yDtp5i5e1g@mail.gmail.com>
X-Gm-Features: Aa3M54oH8VtvBwKQZcvEzvgndMYxUCYPMNjP6GMoYf7GuRTt2RujEIOe_OfRxpA
Message-ID: <CA+EHjTwcm66yCAQW5OX0af+kVX9Nt_g1G7s17k81yDtp5i5e1g@mail.gmail.com>
Subject: Re: [PATCH v6 09/11] KVM: arm64: Select protected VM behaviour by VM flavour
To: Steven Price <steven.price@arm.com>
Cc: kvm@vger.kernel.org, kvmarm@lists.linux.dev, 
	Catalin Marinas <catalin.marinas@arm.com>, Marc Zyngier <maz@kernel.org>, Will Deacon <will@kernel.org>, 
	James Morse <james.morse@arm.com>, Oliver Upton <oliver.upton@linux.dev>, 
	Suzuki K Poulose <suzuki.poulose@arm.com>, Zenghui Yu <yuzenghui@huawei.com>, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Joey Gouly <joey.gouly@arm.com>, Alexandru Elisei <alexandru.elisei@arm.com>, 
	Christoffer Dall <christoffer.dall@arm.com>, linux-coco@lists.linux.dev, 
	Ganapatrao Kulkarni <gankulkarni@os.amperecomputing.com>, Gavin Shan <gshan@redhat.com>, 
	Shanker Donthineni <sdonthineni@nvidia.com>, Alper Gun <alpergun@google.com>, 
	"Aneesh Kumar K . V" <aneesh.kumar@kernel.org>, Emi Kisanuki <fj0570is@fujitsu.com>, 
	Vishal Annapurve <vannapurve@google.com>, WeiLin.Chang@arm.com, 
	Lorenzo Pieralisi <lpieralisi@kernel.org>, Kohei Enju <enju.kohei@fujitsu.com>
Content-Type: text/plain; charset="UTF-8"
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_052209_189208_6E398E55 
X-CRM114-Status: UNSURE (   8.78  )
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
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 4 Dec 2026 at 11:58, Steven Price <steven.price@arm.com> wrote:
>
> Use the VM flavour when choosing the stage-2 fault lock, fault memory
> cache, pre-fault policy and ptdump visibility. This prepares these paths
> for Realm VMs, whose stage-2 tables are managed outside the host.
>
> Move the VM flavour helper outside the nVHE guard so the shared
> fault-lock helpers can use it.
>
> Signed-off-by: Steven Price <steven.price@arm.com>

Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>

Cheers,
/fuad

