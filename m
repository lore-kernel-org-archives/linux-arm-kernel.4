Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2992606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 15 Dec 2026 10:13:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=M9tADmMx;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=BL2NL11e
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:References:In-Reply-To:Subject:CC:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=lqz9PLKVQe0O2WxUv5PIgTFvsAk/7MVHesdY2BLxQiw=; b=M9tADmMxn30CIB
	JHdV33nCsvhFFp9GAedFIUatNNpgQ1aoVXGH+wN1dLrzvDG1Zn7oTqSMIiX3P5r/8ZR2NphchHYW6
	nUriH0ti9S24fgJGDm2V0cZro9jNGbZly1m6mODHjUcmnfACQjTTMfAseWJTeH3NVg5eM+bgUrMEQ
	ufs4Vyu35XYP/hem+wkL5Gx294X3HnvwfVXpF/0IWJsH9l83kGoyveHppg/WyEFeXzDDOqQ4s4Sr6
	vWd+zNKu25QfQSIqtGE6Yh/6godWJvP5quKqmXJe1AbdAG9ROj9HLG0y5qBQcb59LGcGNBP3kh49+
	YyyvKpCt/uvqBD5vpEhw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdPXK-0000000A6z7-2ssY;
	Tue, 15 Dec 2026 10:13:34 +0000
Received: from out-155.mta1.migadu.com ([2001:41d0:203:375::9b] helo=mta1.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdPXH-0000000A6ya-2KmI
	for linux-arm-kernel@lists.infradead.org;
	Tue, 15 Dec 2026 10:13:33 +0000
X-Envelope-To: linux-arm-kernel@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=wENTQiIkKVdK4ZlqXI8FS77SRMkxj1soo1qjBFGcLJY=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797329607; v=1; x=1797934407;
 b=BL2NL11eG0c6dqkHn+bDSozTdtu5/nXzJvZt2yziYJLjyvErM0edGiTcxTdxXve0+3h7IXsf
 YMuqiba7UgiI4wqXur+s1VYlYvlNkP2TooUvB537Pt/5AVvB83bEWknFGUzFQghN1CGwr3652x8
 eIgDtZRnVrO58JqzHjp35JGQ=
X-Envelope-To: linux-arm-kernel@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id e0839f526d4b00ea;
	Tue, 15 Dec 2026 10:13:27 +0000
X-Mizu-Trace-ID: e0839f526d4b00ea
X-Migadu-Flow: FLOW_OUT
Date: Tue, 15 Dec 2026 10:13:27 +0000
From: Bradley Morgan <bradley.morgan@linux.dev>
To: Mark Rutland <mark.rutland@arm.com>
CC: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>,
 Mark Brown <broonie@kernel.org>, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: =?US-ASCII?Q?Re=3A_=5BPATCH_1/2=5D_arm64/fpsimd=3A_signal=3A_Req?=
 =?US-ASCII?Q?uire_ZA_context_when_restoring_ZT_context?=
In-Reply-To: <ayANa90hDjj1yJTa@J2N7QTR9R3.cambridge.arm.com>
References: <20261110221836.3265929-1-bradley.morgan@linux.dev> <20261110221836.3265929-2-bradley.morgan@linux.dev> <ayANa90hDjj1yJTa@J2N7QTR9R3.cambridge.arm.com>
Message-ID: <15641288-8928-459E-B1FC-BFFBA277CFF8@linux.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_021332_551165_8919F773 
X-CRM114-Status: GOOD (  23.11  )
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
X-Spam-Status: No, score=-17.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 14 December 2026 15:38:19 GMT, Mark Rutland <mark.rutland@arm.com>
wrote:
>At a high-level, I don't think we should take this patch. Rationale
>below.
>
>On Tue, Nov 10, 2026 at 10:18:35PM +0000, Bradley Morgan wrote:
>> When restoring the signal frame, restore_zt_context() checks whether ZA
>> is enabled via thread_za_enabled(&current->thread). However, if user.za
>> is omitted from the signal frame, restore_za_context() is skipped
>entirely.
>
>That's a common pattern for signal frames.
>
>Per restore_sigframe(), when resetoring signal frames, we don't mandate
>the presence of:
>
>* The GCS frame (GCS_MAGIC)
>* The TPIDR2 sigframe (TPIDR2_MAGIC)
>* The FPMR frame (FPMR_MAGIC)
>* The ZA frame (ZA_MAGIC)
>* The ZT frame (ZT_MAGIC)
>* The POE frame (POE_MAGIC)
>
>For all of those, if the signal frame doesn't exist, the current state
>(before the sigreturn) will be inherited.
>
>However, per setup_sigframe(), we create the following:
>
>* FPSIMD_MAGIC, if system_supports_fpsimd()
>* ESR_MAGIC, always
>* GCS_MAGIC, if system_supports_gcs()
>* SVE_MAGIC, if (system_supports_sve() || system_supports_sme())
>* TPIDR2_MAGIC, if system_supports_tpidr2()
>* FPMR_MAGIC, if system_supports_fpmr()
>* POE_MAGIC, if system_supports_poe()
>* ZA_MAGIC, if system_supports_sme()
>* ZT_MAGIC, if system_supports_sme2()
>
>In order to have a ZT_MAGIC frame without a ZA_MAGIC frame, userspace
>would have to remove or corrupt the ZA_MAGIC frame, which it can equally
>do for any of the other signal frames above.
>
>Why do we care about that specifically, and not all the other cases
>above?
>
>> If the signal handler touched SME prior to rt_sigreturn(), ZA remains
>> enabled in current->thread.svcr from the handler context, causing
>> thread_za_enabled() to succeed and restore_zt_context() to write
>userspace
>> ZT data without restoring ZA state.
>
>For this to happen, userspace must have corrupted the signal frames. The
>live ZA state will be inherited across the sigreturn, which can equally
>happen *without* a ZT signal frame.
>
>> Require user->za to be present in the signal frame before restoring ZT.
>> 
>> Fixes: ee072cf70804 ("arm64/sme: Implement signal handling for ZT")
>
>What functional bug is this fixing?
>
>AFAICT, the only potential concerns here are:
>
>* When userspace corrupts the ZA signal frame, userspace will inherit
>  its own live ZA state across a sigreturn. This is not a security
>  concern.
>
>* When userspace corrupts the ZA signal frame, the restore of the ZT
>  signal frame might fail non-deterministically depending on whether the
>  signal handler set PSTATE.ZA. Again, this is not a security concern.
>
>Am I missing something?
>
>While I'm not against being stricter on signal return generally, as-is
>this is not a functional fix (and doesn't need to be CC'd to stable),
>and I don't see a reason to do this specifically in isolation.

AHH crap, fair enough :( could you review patch 2??

>
>Mark.
>
>> Cc: stable@vger.kernel.org
>> Signed-off-by: Bradley Morgan <bradley.morgan@linux.dev>
>> ---
>>  arch/arm64/kernel/signal.c | 2 +-
>>  1 file changed, 1 insertion(+), 1 deletion(-)
>> 
>> diff --git a/arch/arm64/kernel/signal.c b/arch/arm64/kernel/signal.c
>> index 6a06a4e352b1d..20d5f19921e0d 100644
>> --- a/arch/arm64/kernel/signal.c
>> +++ b/arch/arm64/kernel/signal.c
>> @@ -678,7 +678,7 @@ static int restore_zt_context(struct user_ctxs
>*user)
>>  	u16 nregs;
>>  
>>  	/* ZA must be restored first for this check to be valid */
>> -	if (!thread_za_enabled(&current->thread))
>> +	if (!user->za || !thread_za_enabled(&current->thread))
>>  		return -EINVAL;
>>  
>>  	if (user->zt_size != ZT_SIG_CONTEXT_SIZE(1))
>> -- 
>> 2.53.0
>> 
>

--- Thanks!

