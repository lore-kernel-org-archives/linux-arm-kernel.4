Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A865606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 22:12:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gJ47SSnx;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=bmak.me header.i=@bmak.me header.a=rsa-sha256 header.s=zmail header.b=NkkqQi27
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=lGzSI7V2pgUtO1XQTUxLHdGEevyaDCZ/mXuxKHKesqc=; b=gJ47SSnxxlsGuvZ0e/vDSI+ZO/
	O7+Rm9OiKAFR70xR0iRz3o9gm0LVn13QW31S3DxUziMcBsw7odTnS/vN1rFsXXEKJ7CgvbMRSYK5L
	xUyzGuivHMPc+mxxFW8KxIQFFX0oBcwxaPdS8JPtqr3z1HPO+y6tJd8MLGI3Z/QqCFtBPsuGEc57f
	SbtczirBgxU7+Sa2/ar3D6dAA7xC+a8JIaemfelNmPsjne8e6XKg49SmI/WJIZB8CwVaQRHJg2+zQ
	CU3oaPxLHlFjehVYOtyjW0RtN3XEgUVDMQLKD4lRKOObsYS/HhpPX4121stOQ3EDpUCyu8KYS4BdE
	MAqlz/Mg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg85R-0000000BgW7-37eO;
	Tue, 22 Dec 2026 22:12:01 +0000
Received: from sender5-pp-g120.zoho.com ([165.173.182.120])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg85P-0000000BgVh-07Bm
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 22:12:00 +0000
ARC-Seal: i=1; a=rsa-sha256; t=1797977486; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=PvH9Sqlrc7EuVMCm1VnN51Q8jASJF/jBwsawVWOAfHZuG9H6cO3ZanAgjBcoX5WQteHxakuGlhq8vWQyrqYWtaVKIzdTfA8/0MH2kJVACM0N1weelh68ylLigs5Q+2V5QKEukzFQcrgG5csHIryH3kROeVEC8+YvKa1LtuUiqFk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1797977486; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=lGzSI7V2pgUtO1XQTUxLHdGEevyaDCZ/mXuxKHKesqc=; 
	b=M06q5AmBgm6ZOZWS9V+IZjC/gDHX+VGazNhR4tTYR3Grv9RfIRZTvFvCzChk/U336NJQIw+K6zuJOCo+Co0S6NH+hrN6Du/4el8+3UgRYqHU1QpH41qHzUzdItE6BP2lXfq5kuUUn60Z7Xp2YHqXdMcfKWMPHax+l+MerEymsMg=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=bmak.me;
	spf=pass  smtp.mailfrom=brian@bmak.me;
	dmarc=pass header.from=<brian@bmak.me>
DKIM-Signature: a=rsa-sha256; b=NkkqQi27MPN7LOfSpnyk/cFT12P4ZSvd1bQeJFrUiY4FrwE50NGxClEdf0/hYE8Yr6lEzXSgfioo3cwCC3T8rgfDlJcrCjdY+kxSxT4+B2q21oAONmo7wB84iXRmB3D93qcxNwZrVVI+eKEmxOGMb9mSq470z61+Cf7pAlb3NWg=; c=relaxed/relaxed; s=zmail; d=bmak.me; v=1; bh=lGzSI7V2pgUtO1XQTUxLHdGEevyaDCZ/mXuxKHKesqc=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797977485044579.1093844996008;
	Tue, 22 Dec 2026 14:11:25 -0800 (PST)
From: Brian Mak <brian@bmak.me>
To: Kees Cook <kees@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>
Cc: Jan Kara <jack@suse.cz>,
	Max Filippov <jcmvbkbc@gmail.com>,
	Russell King <linux@armlinux.org.uk>,
	=?UTF-8?q?Thomas=20Wei=C3=9Fschuh?= <thomas.weissschuh@linutronix.de>,
	linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Brian Mak <brian@bmak.me>,
	stable@vger.kernel.org
Subject: [PATCH] binfmt_elf_fdpic: Size the stack from the filled auxv
Date: Tue, 22 Dec 2026 14:10:42 -0800
Message-ID: <20261222221042.660336-1-brian@bmak.me>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-ZohoMailClient: External
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_141159_120664_37EB6DDE 
X-CRM114-Status: GOOD (  13.54  )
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
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 32-bit ARM with an MMU, CONFIG_VDSO=y, and CONFIG_BINFMT_ELF_FDPIC=y,
executing any FDPIC program hits BUG_ON(csp != sp) in
create_elf_fdpic_tables(). Any user who can run a program can trigger it.

The stack is sized from a count of the auxv entries that is made before
they are written. The count includes AT_VECTOR_SIZE_ARCH for ARCH_DLINFO,
but ARM doesn't define it, so AT_SYSINFO_EHDR isn't counted.

Commit c6a09e342f8e ("binfmt_elf_fdpic: fix AUXV size calculation when
ELF_HWCAP2 is defined") fixed a similar bug for another uncounted entry.
Instead of fixing the count again, fill saved_auxv first and take the
size from it. The layout of the stack doesn't change where the count was
right.

The entry has been missing from the count since commit 382e67aec6a7 ("ARM:
enable elf_fdpic on systems with an MMU"). At first, AT_SYSINFO_EHDR only
overwrote AT_HWCAP. It became a crash when the loader started to copy
saved_auxv.

Fixes: 10e29251be0e ("binfmt_elf_fdpic: fix /proc/<pid>/auxv")
Cc: stable@vger.kernel.org
Signed-off-by: Brian Mak <brian@bmak.me>
---
 fs/binfmt_elf_fdpic.c | 40 ++++++++++++----------------------------
 1 file changed, 12 insertions(+), 28 deletions(-)

diff --git a/fs/binfmt_elf_fdpic.c b/fs/binfmt_elf_fdpic.c
index d3872169f55e..3254ec4f1977 100644
--- a/fs/binfmt_elf_fdpic.c
+++ b/fs/binfmt_elf_fdpic.c
@@ -507,7 +507,7 @@ static int create_elf_fdpic_tables(struct linux_binprm *bprm,
 				   struct elf_fdpic_params *interp_params)
 {
 	const struct cred *cred = current_cred();
-	unsigned long sp, csp, nitems;
+	unsigned long sp, csp;
 	elf_caddr_t __user *argv, *envp;
 	size_t platform_len = 0, len;
 	char *k_platform, *k_base_platform;
@@ -591,33 +591,6 @@ static int create_elf_fdpic_tables(struct linux_binprm *bprm,
 		current->mm->context.interp_fdpic_loadmap = (unsigned long) sp;
 	}
 
-	/* force 16 byte _final_ alignment here for generality */
-#define DLINFO_ITEMS 15
-
-	nitems = 1 + DLINFO_ITEMS + (k_platform ? 1 : 0) +
-		(k_base_platform ? 1 : 0) + AT_VECTOR_SIZE_ARCH;
-
-	if (bprm->have_execfd)
-		nitems++;
-#ifdef ELF_HWCAP2
-	nitems++;
-#endif
-#ifdef ELF_HWCAP3
-	nitems++;
-#endif
-#ifdef ELF_HWCAP4
-	nitems++;
-#endif
-
-	csp = sp;
-	sp -= nitems * 2 * sizeof(unsigned long);
-	sp -= (bprm->envc + 1) * sizeof(char *);	/* envv[] */
-	sp -= (bprm->argc + 1) * sizeof(char *);	/* argv[] */
-	sp -= 1 * sizeof(unsigned long);		/* argc */
-
-	csp -= sp & 15UL;
-	sp -= sp & 15UL;
-
 	/* Create the ELF interpreter info */
 	elf_info = (elf_addr_t *)mm->saved_auxv;
 	/* update AT_VECTOR_SIZE_BASE if the number of NEW_AUX_ENT() changes */
@@ -677,6 +650,17 @@ static int create_elf_fdpic_tables(struct linux_binprm *bprm,
 	elf_info += 2;
 
 	ei_index = elf_info - (elf_addr_t *)mm->saved_auxv;
+
+	csp = sp;
+	sp -= ei_index * sizeof(elf_addr_t);
+	sp -= (bprm->envc + 1) * sizeof(char *);	/* envv[] */
+	sp -= (bprm->argc + 1) * sizeof(char *);	/* argv[] */
+	sp -= 1 * sizeof(unsigned long);		/* argc */
+
+	/* force 16 byte _final_ alignment here for generality */
+	csp -= sp & 15UL;
+	sp -= sp & 15UL;
+
 	csp -= ei_index * sizeof(elf_addr_t);
 
 	/* Put the elf_info on the stack in the right place.  */

base-commit: 36a892d0dc65d9e8720dba821643dd267079a54e
-- 
2.56.1


