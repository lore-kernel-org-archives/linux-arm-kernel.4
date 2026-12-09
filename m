Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68612606A33F
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 12:23:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VXlSCN8N;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=FNrGeg06
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=xbYmujUUSc5Aol4TuNZbdaa1PssCnWyBjAFp0k6Eo6g=; b=VXlSCN8N+VNCi+
	LWkgYrVd1uxlL9oxk7rg/qk3658qQf7bOJjMDvB/8ZDm0ZAH7p6GZwyvwSNMgg62KY1NrMidyKT9u
	/tvYyMIPoX9K2eHsSV6mbF7mKzPY9W38z8yIWqdZL064bfAJvCcmyC/vKaWUkp95qIUagONT/n9zD
	JBxCnPyUOFxinkWeiJiNra+Gjjou+TfJJnItpmpD4LfUeFc/Ok+H8OvDdiQ+H7qIZ0cSRe5VmSR7R
	jfprXNdwx5wac5+0grmvlAKcVn36ahAj0KQlH1RXWPdj0w0MgvJq9VaK5BmoNXMRTVrPf5Ese3jOm
	IVAhWTojzIxszwP+0Bgw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbGhF-0000000BzXK-0ShK;
	Wed, 09 Dec 2026 12:22:57 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbGhB-0000000BzWh-2h44
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 12:22:55 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 277C51476;
	Wed,  9 Dec 2026 04:22:50 -0800 (PST)
Received: from [10.211.55.3] (unknown [10.57.80.61])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id C4F043F7B4;
	Wed,  9 Dec 2026 04:22:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796818972; bh=3YFnG5RyACXOevfwv5ULiXJs6BvXBeaCCpktjxoZYhs=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=FNrGeg06TYgFRRbREzJiKj9J5yLqqoPRmTdmYsJPc3P0Mp87ShlchI0ufqG2gKHnV
	 hGR48OxehxC5s+VSfW60glHeNAMCvGVTG0vRZF6UNkk5yVvAJVlYnlBQ/x14DqBFpA
	 l/36gZ3PO3yju8ssOWbO5cBFmDVWagMVv8r5TqyI=
Message-ID: <a49da777-2fa1-4b3b-b7fb-1526022d143f@arm.com>
Date: Wed, 9 Dec 2026 12:22:49 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Thunderbird Daily
Subject: Re: [PATCH] arm_mpam: make the mon_sel_lock guard return -EIO
To: Ping Li <leeonion.muyu@gmail.com>
Cc: James Morse <james.morse@arm.com>,
 Reinette Chatre <reinette.chatre@intel.com>, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org
References: <20261209114211.2449142-1-leeonion.muyu@gmail.com>
Content-Language: en-US
From: Ben Horgan <ben.horgan@arm.com>
In-Reply-To: <20261209114211.2449142-1-leeonion.muyu@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_042254_095281_F61BEE65 
X-CRM114-Status: GOOD (  11.00  )
X-Spam-Score: -4.4 (----)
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
X-Spam-Status: No, score=-8.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Ping,

On 09/12/2026 11:42, Ping Li wrote:
> Hi Ben, Hi Reinette,
> 
> Thanks for sorting this out. Reinette, thanks for the detailed look -
> and good point on IS_ERR_OR_NULL().
> 
> I'm happy to prepare a v2: switch the guard's cleanup condition to
> !IS_ERR_OR_NULL(), drop the Fixes tag, and update the commit message
> back to the internal-consistency description (without the resctrl
> justification). Would you like a v2 from me, or would you rather pick
> it up again from your side with these changes? Either works for me.

A v2 would be good if you don't mind.

Thanks,

Ben

> 
> Thanks,
> Ping


